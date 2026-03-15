import json

class analytics:
    def __init__(self, cohere_client):
        self.co = cohere_client

    def shealert_support(self, user_message: str):
        """
        AI model that provides supportive, non-judgmental help for people
        experiencing distress, abuse, or safety concerns.
        """
        try:

            prompt = f"""
            You are "She Alert", an empathetic AI supporting women in India with safety, legal, and emotional issues.

            Respond briefly (around 100 words or less) in a single natural paragraph — mention a relevant law and helpline number (181 or 1091), 
            and end by asking a clarifying question to guide the next step.

            Avoid bullet points or long explanations.

            User message: "{user_message}"
            """


            response = self.co.chat(
                message=prompt,
                model="command-a-03-2025",
            ).text

            return response.strip()

        except Exception as e:
            print("Error in shealert_support:", str(e))
            return "I'm here for you. Something went wrong processing your message, but you can always call 1091 (Women Helpline) or 100 (Police). You’re not alone."
