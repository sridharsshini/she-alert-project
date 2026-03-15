/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.3-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: she_alert
-- ------------------------------------------------------
-- Server version	11.8.3-MariaDB-1+b1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `chat_bot`
--

DROP TABLE IF EXISTS `chat_bot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_bot` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(255) DEFAULT NULL,
  `humen` varchar(255) DEFAULT NULL,
  `bot` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_bot`
--

LOCK TABLES `chat_bot` WRITE;
/*!40000 ALTER TABLE `chat_bot` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `chat_bot` VALUES
(1,'1','hello','Hi there! I’m She Alert, here to listen and support you. If you’re feeling distressed, facing any kind of trouble, or just need someone to talk to, I’m here for you. You’re not alone, and it’s okay to reach out. How can I help you today?'),
(2,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the *Protection of Women from Domestic Violence Act, 2005* provides legal protection against abuse. You can also reach out to the Women Helpline by dialing **181** for immediate assistance and counseling. Is there a specific situation or concern you’d like to discuss further?'),
(3,'1','hii','Hi there! I\'m here to support you. If you\'re facing any safety, legal, or emotional concerns, know that you\'re not alone. In India, the **Protection of Women from Domestic Violence Act, 2005** provides legal protection against abuse. You can also reach out to the **Women’s Helpline** at **181** for immediate assistance and counseling. Is there something specific you\'d like to discuss or any situation you\'re currently dealing with?'),
(4,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards you against abuse. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know if you’re dealing with a specific situation, and I’ll guide you further. How can I assist you today?'),
(5,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards your rights. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know more about your situation so I can guide you better—are you looking for legal advice, emotional support, or immediate help?'),
(6,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards you against abuse. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know more about your situation so I can guide you better—are you looking for legal advice, emotional support, or immediate help?'),
(7,'1','whell','It seems like you’re looking for support, but I’m not sure what you need. If you’re facing any safety or emotional concerns, remember that the **National Women’s Helpline (181)** is available 24/7 for immediate assistance in multiple languages. Additionally, under the **Protection of Women from Domestic Violence Act (2005)**, you have legal rights to seek protection and justice. If you’re in an emergency, you can also dial **1091** for quick help. Could you share more about what’s troubling you so I can guide you better?'),
(8,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards you against abuse. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know if you’d like more details about legal rights, emergency steps, or emotional support—how can I assist you further?'),
(9,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards you against abuse. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know if you’re dealing with a specific situation, and I’ll guide you further. How can I assist you today?'),
(10,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards your rights. You can reach out to the **Women Helpline** at **181** for immediate assistance and counseling. Additionally, **1091** is available for women in distress. Let me know if you’d like more information on legal steps, counseling, or emergency resources. How can I assist you further today?'),
(11,'1','hello','Hello! I’m here to support you. If you’re facing any safety, legal, or emotional concerns, remember that the **Protection of Women from Domestic Violence Act, 2005** safeguards your rights. You can reach out to the **Women Helpline** at **181** for immediate assistance and guidance. Additionally, **1091** is available for women in distress. Let me know what specific situation you’re dealing with so I can provide more tailored advice. How can I assist you further?'),
(12,'1','some one hitting me','I\'m so sorry to hear that you\'re in this situation. Domestic violence is a serious offense under the Protection of Women from Domestic Violence Act, 2005, which protects women from physical, emotional, and sexual abuse. You can immediately call the Women Helpline at **181** or **1091** for emergency assistance and support. These helplines are available 24/7 and can connect you with police, medical help, or counseling services. Are you in a safe place right now, or do you need immediate help to reach a secure location?'),
(13,'1','law for mental apusing','Mental abuse, including emotional and psychological harassment, is a serious issue and is covered under various laws in India. The Protection of Women from Domestic Violence Act, 2005, recognizes verbal, emotional, and psychological abuse as forms of domestic violence. If you\'re facing such a situation, you can reach out to the Women Helpline by dialing **181** for immediate support and guidance. This helpline provides assistance in multiple languages and is available 24/7. Could you share more about your situation so I can offer more specific advice or resources?'),
(14,'1','some one try to kill me','I\'m so sorry to hear that you\'re in such a terrifying situation. Your safety is the top priority. Under the Indian Penal Code (IPC), attempted murder is a serious offense, and you have the right to seek legal protection. Please call the Women Helpline at **181** immediately for emergency support and guidance. They can connect you with police assistance and legal aid. Are you in a safe place right now, or do you need help reaching a secure location?'),
(15,'1','sec abusiing','It sounds like you\'re dealing with a serious situation involving sexual abuse, which is a criminal offense under the Indian Penal Code (IPC) Section 375 and Section 376. You are not alone, and there are resources to help you. You can reach out to the Women Helpline by calling 181, which provides support and guidance in such cases. Additionally, the National Commission for Women (NCW) helpline at 1091 can assist with legal and emotional support. It’s important to take action for your safety and well-being. Can you share more about your situation so I can guide you further?'),
(16,'1','i fuck someone','It sounds like you might be dealing with a sensitive situation. In India, the law protects individuals from sexual offenses under the Indian Penal Code (Section 375), which defines and penalizes rape and related crimes. If you’re feeling unsafe or need immediate support, you can call the Women’s Helpline at **181** or **1091** for assistance. These helplines offer confidential support and guidance. Could you clarify if you’re seeking legal advice, emotional support, or help with a specific situation?'),
(17,'1','i hit some one and geting blood what the law protoes him?','It sounds like you\'re in a distressing situation. Under the Indian Penal Code (IPC), Section 323 deals with voluntarily causing hurt, which could apply here. However, self-defense is a valid legal ground if you were protecting yourself. The National Women’s Helpline (181) can provide immediate support and guidance on legal and safety concerns. You can also reach out to the Women in Distress helpline (1091) for assistance. Could you clarify if you were acting in self-defense or if there’s more to the situation? This will help me guide you better.');
/*!40000 ALTER TABLE `chat_bot` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `help_line`
--

DROP TABLE IF EXISTS `help_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_line` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `location` varchar(255) DEFAULT NULL,
  `police` varchar(255) DEFAULT NULL,
  `legal` varchar(255) DEFAULT NULL,
  `medical` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `help_line`
--

LOCK TABLES `help_line` WRITE;
/*!40000 ALTER TABLE `help_line` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `help_line` VALUES
(1,'salem','9876543210','9876543210','9876543210');
/*!40000 ALTER TABLE `help_line` ENABLE KEYS */;
UNLOCK TABLES;
commit;

--
-- Table structure for table `user_details`
--

DROP TABLE IF EXISTS `user_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `emergency_email` varchar(255) DEFAULT NULL,
  `dob` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `number` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `police` varchar(255) DEFAULT NULL,
  `legal` varchar(255) DEFAULT NULL,
  `medical` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_details`
--

LOCK TABLES `user_details` WRITE;
/*!40000 ALTER TABLE `user_details` DISABLE KEYS */;
set autocommit=0;
INSERT INTO `user_details` VALUES
(1,'gokul','gokul','gokul@gmail.com','123','gokul@gmail.com','2025-10-22','male','salem','9876543210',NULL,'9876543210','9876543210','9876543210');
/*!40000 ALTER TABLE `user_details` ENABLE KEYS */;
UNLOCK TABLES;
commit;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2025-10-21 13:02:35
