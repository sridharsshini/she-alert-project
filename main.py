from flask import *
import data_base
from werkzeug.utils import secure_filename
from email.mime.multipart import MIMEMultipart
from email.mime.text import MIMEText
import random
import cohere
import analytics
import requests

aa = data_base.data_base()

# Fetch API key from your PythonAnywhere endpoint
resp = requests.get("https://gvasan.pythonanywhere.com/api_key")

if resp.status_code == 200:
    api_key = resp.text.strip()
else:
    raise Exception(f"Failed to fetch API key: {resp.status_code} {resp.text}")

cohere_client = cohere.Client(api_key)
ana = analytics.analytics(cohere_client)

app = Flask(__name__)
app.config['SECRET_KEY'] = '1'


def are_friends(user1, user2):
    result = aa.show(
        f"SELECT * FROM friend_requests WHERE (sender_id = '{user1}' AND receiver_id = '{user2}' AND status = 'accepted') OR (sender_id = '{user2}' AND receiver_id = '{user1}' AND status = 'accepted')")
    return result is not None


@app.route("/")
def index():
    return render_template('login.html')


@app.route("/login", methods=['post', 'get'])
def login():
    if request.method == "POST":
        a = request.form['box1']
        b = request.form['box2']
        data = aa.show("select * from user_details where username='" + a + "' and password='" + b + "'")

        if data:
            session['user_id'] = data[0][0]
            session['location'] = data[0][8]
            session['E_email'] = data[0][5]
            return redirect(url_for("user_home"))
        else:
            return render_template("login.html", data="username or password is incorrect")
    else:
        return render_template("login.html")


@app.route("/signup", methods=['post', 'get'])
def signup():
    if request.method == "POST":
        a = request.form['box1']
        b = request.form['box2']
        c = request.form['box3']
        d = request.form['box4']
        e = request.form['box5']
        f = request.form['box6']
        g = request.form['box7']
        h = request.form['box8'].lower()
        i = request.form['box9']

        data = aa.show(f"select * from user_details where username='{f}' ")
        if data:
            return jsonify({'message': "Username already exists"})
        else:
            details = aa.showone(f"select police,legal,medical from help_line where location = '{h}'")
            aa.register(f"INSERT INTO user_details(name,username,email,password,emergency_email,dob,gender,location,number,police,legal,medical) values ('{a}','{b}','{c}','{d}','{e}','{f}','{g}','{h}','{i}','{details[0]}','{details[0]}','{details[0]}')")
            return jsonify({'message': "Registration successful"})
    else:
        return render_template('signup.html')


@app.route("/user_home")
def user_home():
    return render_template("home.html")


@app.route("/chat_bot", methods=['POST', 'GET'])
def chat():
    if request.method == "POST":
        user_query = request.form['box11'].strip()
        response = ana.shealert_support(user_query)

        # Format response with paragraph breaks and highlights, with no bold at all
        import re
        paragraphs = re.split(r'(?<=[.!?]) +', response)
        html_response = ""
        for p in paragraphs:
            # Only highlight law acts or helpline numbers by class, not by bold
            if "protection of women from domestic violence act, 2005" in p.lower():
                p = p.replace(
                    "Protection of Women from Domestic Violence Act, 2005",
                    "<span class='highlight-law'>Protection of Women from Domestic Violence Act, 2005</span>")
            if "Women’s Helpline at **181** or **1091**" in p:
                p = p.replace("Women’s Helpline at **181** or **1091**",
                              "<span class='highlight-law'>Women’s Helpline at 181 or 1091</span>")
            html_response += f"<p>{p}</p>"

        safe_user_query = user_query.replace("'", "''").replace('"', '\"')
        safe_response = html_response.replace("'", "''").replace('"', '\"')

        aa.register(
            f"INSERT INTO chat_bot(user_id,humen,bot) values ('{int(session['user_id'])}','{safe_user_query}','{safe_response}')"
        )

        return render_template("chat_bot.html", bot_response=html_response)
    else:
        return render_template("chat_bot.html")


@app.route("/helpline")
def helpline():
    data = aa.showone(f"select emergency_email,police,legal,medical from user_details where id = {int(session['user_id'])}")
    return render_template("helpline.html", data=data)


@app.route("/send_email1")
def send_email1():
    data = aa.showone(f"select emergency_email,police,legal,medical from user_details where id = {int(session['user_id'])}")
    try:
        email = aa.send_email(session['E_email'])
        return render_template("helpline.html", email=email, data=data)
    except Exception as e:
        return render_template("helpline.html", email="something went worng", data=data)


if __name__ == "__main__":
    app.run(debug=True)
