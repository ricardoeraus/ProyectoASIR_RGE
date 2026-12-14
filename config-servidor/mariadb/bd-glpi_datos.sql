/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: glpi
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-5ubuntu0.1 from Ubuntu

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
-- Dumping data for table `glpi_locations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_locations` WRITE;
/*!40000 ALTER TABLE `glpi_locations` DISABLE KEYS */;
INSERT INTO `glpi_locations` VALUES
(1,0,0,'Línea Ferroviaria LAV','','',0,'Línea Ferroviaria LAV','',1,NULL,'{\"1\":1,\"6\":6,\"9\":9,\"11\":11,\"17\":17,\"25\":25,\"10\":10,\"12\":12,\"13\":13,\"14\":14,\"15\":15,\"16\":16,\"18\":18,\"19\":19,\"20\":20,\"21\":21,\"23\":23,\"24\":24,\"26\":26,\"27\":27,\"28\":28,\"31\":31,\"32\":32}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 20:45:55','2026-11-04 20:45:22'),
(6,0,0,'Edificio Técnico 1',NULL,NULL,1,'Línea Ferroviaria LAV > Edificio Técnico 1',NULL,2,'{\"1\":1}','{\"6\":6}',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'41.657010214790354','-0.90933424715977','','2026-11-04 20:50:28','2026-11-04 20:49:44'),
(9,0,0,'Edificio Técnico 2',NULL,NULL,1,'Línea Ferroviaria LAV > Edificio Técnico 2',NULL,2,'{\"1\":1}','{\"9\":9}',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'41.657010214790354','-0.90933424715977','','2026-11-04 20:53:05','2026-11-04 20:53:05'),
(10,0,0,'BTS 1A','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 1A','',3,'{\"1\":1,\"11\":11}','{\"10\":10}','','','','','','','','','','','2026-11-04 20:58:27','2026-11-04 20:56:44'),
(11,0,0,'RED GSMR','','',1,'Línea Ferroviaria LAV > RED GSMR','',2,'{\"1\":1}',NULL,'','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 20:58:07','2026-11-04 20:58:07'),
(12,0,0,'BTS 2B','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 2B','',3,'{\"1\":1,\"11\":11}','{\"12\":12}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 20:59:25','2026-11-04 20:59:25'),
(13,0,0,'BTS 3A','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 3A','',3,'{\"1\":1,\"11\":11}','{\"13\":13}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 20:59:43','2026-11-04 20:59:43'),
(14,0,0,'BTS 4B','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 4B','',3,'{\"1\":1,\"11\":11}','{\"14\":14}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:00:39','2026-11-04 21:00:39'),
(15,0,0,'BTS 5A','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 5A','',3,'{\"1\":1,\"11\":11}','{\"15\":15}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:00:53','2026-11-04 21:00:53'),
(16,0,0,'BTS 6B','','',11,'Línea Ferroviaria LAV > RED GSMR > BTS 6B','',3,'{\"1\":1,\"11\":11}','{\"16\":16}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:01:12','2026-11-04 21:01:12'),
(17,0,0,'RED OPERADORAS','','',1,'Línea Ferroviaria LAV > RED OPERADORAS','',2,'{\"1\":1}',NULL,'','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:01:28','2026-11-04 21:01:28'),
(18,0,0,'OP 01','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 01','',3,'{\"1\":1,\"17\":17}','{\"18\":18}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:02:08','2026-11-04 21:02:08'),
(19,0,0,'OP 02','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 02','',3,'{\"1\":1,\"17\":17}','{\"19\":19}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:02:24','2026-11-04 21:02:24'),
(20,0,0,'OP 03','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 03','',3,'{\"1\":1,\"17\":17}','{\"20\":20}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:02:40','2026-11-04 21:02:40'),
(21,0,0,'OP 04','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 04','',3,'{\"1\":1,\"17\":17}','{\"21\":21}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:02:57','2026-11-04 21:02:57'),
(23,0,0,'OP 05','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 05','',3,'{\"1\":1,\"17\":17}','{\"23\":23}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:03:41','2026-11-04 21:03:41'),
(24,0,0,'OP 06','','',17,'Línea Ferroviaria LAV > RED OPERADORAS > OP 06','',3,'{\"1\":1,\"17\":17}','{\"24\":24}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:03:52','2026-11-04 21:03:52'),
(25,0,0,'RED SUBESTACIONES','','',1,'Línea Ferroviaria LAV > RED SUBESTACIONES','',2,'{\"1\":1}',NULL,'','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:04:15','2026-11-04 21:04:15'),
(26,0,0,'ATF 1.1','','',25,'Línea Ferroviaria LAV > RED SUBESTACIONES > ATF 1.1','',3,'{\"1\":1,\"25\":25}','{\"26\":26}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:08:37','2026-11-04 21:04:44'),
(27,0,0,'ATI 1.5','','',25,'Línea Ferroviaria LAV > RED SUBESTACIONES > ATI 1.5','',3,'{\"1\":1,\"25\":25}','{\"27\":27}','','','','','','','','','','','2026-11-04 21:05:35','2026-11-04 21:05:30'),
(28,0,0,'SSEE CENTRAL','','',25,'Línea Ferroviaria LAV > RED SUBESTACIONES > SSEE CENTRAL','',3,'{\"1\":1,\"25\":25}','{\"28\":28}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:06:08','2026-11-04 21:06:08'),
(31,0,0,'ATI 2.5','','',25,'Línea Ferroviaria LAV > RED SUBESTACIONES > ATI 2.5','',3,'{\"1\":1,\"25\":25}','{\"31\":31}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:08:12','2026-11-04 21:08:12'),
(32,0,0,'ATF 3.1','','',25,'Línea Ferroviaria LAV > RED SUBESTACIONES > ATF 3.1','',3,'{\"1\":1,\"25\":25}','{\"32\":32}','','','','','','','','41.657010214790354','-0.90933424715977','','2026-11-04 21:08:26','2026-11-04 21:08:26');
/*!40000 ALTER TABLE `glpi_locations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_groups` WRITE;
/*!40000 ALTER TABLE `glpi_groups` DISABLE KEYS */;
INSERT INTO `glpi_groups` VALUES
(1,0,0,'GSM-R','','',NULL,NULL,NULL,'2026-11-12 20:44:30',0,'GSM-R',1,NULL,'{\"1\":1}',1,1,1,1,1,1,1,1,'2026-11-12 20:44:30',0,0),
(2,0,0,'Cableado','','',NULL,NULL,NULL,'2026-11-12 20:44:47',0,'Cableado',1,'[]','{\"2\":2}',1,1,1,1,1,1,1,1,'2026-11-12 20:44:47',0,0),
(3,0,0,'Transmisión','','',NULL,NULL,NULL,'2026-11-12 20:45:00',0,'Transmisión',1,'[]',NULL,1,1,1,1,1,1,1,1,'2026-11-12 20:45:00',0,0),
(4,0,0,'ISP','','',NULL,NULL,NULL,'2026-11-12 20:45:10',0,'ISP',1,'[]','{\"4\":4}',1,1,1,1,1,1,1,1,'2026-11-12 20:45:10',0,0),
(5,0,0,'General','','',NULL,NULL,NULL,'2026-11-12 20:45:23',0,'General',1,'[]','{\"5\":5}',1,1,1,1,1,1,1,1,'2026-11-12 20:45:23',0,0);
/*!40000 ALTER TABLE `glpi_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_itilcategories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_itilcategories` WRITE;
/*!40000 ALTER TABLE `glpi_itilcategories` DISABLE KEYS */;
INSERT INTO `glpi_itilcategories` VALUES
(1,0,0,0,'Incidencia','Incidencia','',1,0,0,0,'',NULL,'{\"1\":1}',1,0,0,0,0,1,1,1,1,'2026-11-12 15:36:59','2026-11-12 15:36:59'),
(2,0,0,0,'Mantenimiento preventivo','Mantenimiento preventivo','',1,0,0,0,'','[]','{\"2\":2}',1,0,0,0,0,1,1,1,1,'2026-11-12 15:37:18','2026-11-12 15:37:18'),
(3,0,0,0,'Instalación','Instalación','',1,0,0,0,'','[]','{\"3\":3}',1,0,0,0,0,1,1,1,1,'2026-11-12 15:37:36','2026-11-12 15:37:36');
/*!40000 ALTER TABLE `glpi_itilcategories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_assets_assetdefinitions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_assets_assetdefinitions` WRITE;
/*!40000 ALTER TABLE `glpi_assets_assetdefinitions` DISABLE KEYS */;
INSERT INTO `glpi_assets_assetdefinitions` VALUES
(1,'ROUTERS','Router','ti-router',NULL,'',1,'[]','{\"4\":3871,\"7\":3871,\"6\":3871}','[]','[]','2026-10-19 19:59:16','2026-12-12 20:06:56'),
(2,'Switches','Videovigilancia','ti-brand-zoom',NULL,'',1,'[]','{\"4\":3871,\"7\":3871,\"6\":3871}','[]','[]','2026-10-19 21:00:17','2026-12-12 20:08:25'),
(3,'Switch','Switch','ti-hierarchy-2',NULL,'',1,'[]','{\"4\":3871,\"7\":3871,\"6\":3871}','[]','[]','2026-11-04 21:13:48','2026-12-12 20:17:29'),
(4,'TelefonoIP','Teléfono ','ti-phone',NULL,'',1,'[]','{\"4\":3871,\"7\":4,\"6\":4}','[]','[]','2026-11-04 21:14:50','2026-12-12 20:06:36'),
(9,'Cables','Cables','ti-vector-spline',NULL,'',1,'[]','{\"4\":3871,\"7\":3871,\"6\":3871}','[]','[]','2026-12-12 20:14:28','2026-12-12 20:17:03');
/*!40000 ALTER TABLE `glpi_assets_assetdefinitions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_assets_assetmodels`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_assets_assetmodels` WRITE;
/*!40000 ALTER TABLE `glpi_assets_assetmodels` DISABLE KEYS */;
INSERT INTO `glpi_assets_assetmodels` VALUES
(1,4,'SIP-T54W','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:20:38','2026-12-12 19:20:25'),
(2,4,'SIP-T31P','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:20:55','2026-12-12 19:20:55'),
(4,1,'NE 8000 M4','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:41:08','2026-12-12 19:41:08'),
(5,3,'S5732-H','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:48:03','2026-12-12 19:48:03'),
(6,3,'PDC1K2S12-CE','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:50:38','2026-12-12 19:50:38'),
(7,1,'PDC1K2S12-CE','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:52:45','2026-12-12 19:52:45'),
(8,1,'10-Port 10GE(SFP+)/GE(SFP) PIC','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:54:17','2026-12-12 19:54:17'),
(9,1,'2-Port 100GE/50GE (QSFP28) PIC','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:55:23','2026-12-12 19:55:23'),
(10,1,'16-Port E1 PIC','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 19:56:49','2026-12-12 19:56:49'),
(11,2,'AUTODOME IP starlight 5000i IR','','',0,1,1,0,0,0,NULL,NULL,NULL,'2026-12-12 20:02:06','2026-12-12 20:02:06');
/*!40000 ALTER TABLE `glpi_assets_assetmodels` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_assets_assettypes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_assets_assettypes` WRITE;
/*!40000 ALTER TABLE `glpi_assets_assettypes` DISABLE KEYS */;
INSERT INTO `glpi_assets_assettypes` VALUES
(1,4,'IP','','2026-12-12 19:21:34','2026-12-12 19:21:34'),
(2,9,'Ethernet','','2026-12-12 20:18:45','2026-12-12 20:18:45'),
(3,9,'Fibra Óptica','','2026-12-12 20:19:21','2026-12-12 20:19:21');
/*!40000 ALTER TABLE `glpi_assets_assettypes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping data for table `glpi_profilerights`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `glpi_profilerights` WRITE;
/*!40000 ALTER TABLE `glpi_profilerights` DISABLE KEYS */;
INSERT INTO `glpi_profilerights` VALUES
(11,6,'queuednotification',0),
(31,7,'domain',31),
(57,7,'solutiontemplate',23),
(58,7,'itilfollowuptemplate',23),
(59,7,'itilvalidationtemplate',23),
(65,4,'knowbasecategory',23),
(70,6,'changevalidation',20),
(101,4,'location',23),
(102,6,'domain',0),
(116,6,'projecttask',1025),
(117,7,'projecttask',1025),
(133,6,'solutiontemplate',0),
(134,6,'itilfollowuptemplate',0),
(135,6,'itilvalidationtemplate',0),
(142,4,'itilcategory',23),
(146,4,'changevalidation',1044),
(159,4,'queuednotification',31),
(194,4,'projecttask',1145),
(197,7,'taskcategory',23),
(198,7,'tasktemplate',23),
(199,7,'cable_management',31),
(211,4,'solutiontemplate',23),
(212,4,'itilfollowuptemplate',23),
(213,4,'itilvalidationtemplate',23),
(226,4,'computer',0),
(227,4,'monitor',0),
(228,4,'software',0),
(229,4,'networking',0),
(230,4,'internet',0),
(231,4,'printer',0),
(232,4,'peripheral',0),
(233,4,'cartridge',0),
(234,4,'consumable',0),
(235,4,'phone',0),
(236,4,'contact_enterprise',255),
(237,4,'document',255),
(238,4,'contract',255),
(239,4,'infocom',23),
(240,4,'knowbase',15383),
(241,4,'reservation',1055),
(242,4,'reports',1),
(243,4,'dropdown',23),
(244,4,'device',23),
(245,4,'typedoc',23),
(246,4,'link',159),
(247,4,'config',1023),
(248,4,'rule_ticket',1047),
(249,4,'rule_import',23),
(250,4,'rule_location',23),
(251,4,'rule_ldap',23),
(252,4,'rule_softwarecategories',23),
(253,4,'search_config',3072),
(255,4,'domain',31),
(256,4,'profile',23),
(257,4,'user',15519),
(258,4,'group',119),
(259,4,'entity',3327),
(260,4,'transfer',23),
(261,4,'logs',1),
(262,4,'reminder_public',159),
(263,4,'rssfeed_public',159),
(264,4,'bookmark_public',23),
(265,4,'backup',1045),
(266,4,'ticket',523295),
(267,4,'followup',64535),
(268,4,'task',64535),
(269,7,'project',1151),
(272,4,'planning',3073),
(273,6,'taskcategory',0),
(274,6,'tasktemplate',0),
(275,6,'cable_management',0),
(276,4,'statistic',1),
(277,4,'password_update',1),
(278,4,'show_group_hardware',1),
(279,4,'rule_dictionnary_software',23),
(280,4,'rule_dictionnary_dropdown',23),
(281,4,'budget',127),
(282,4,'notification',23),
(283,4,'rule_mailcollector',23),
(290,4,'calendar',23),
(291,4,'slm',279),
(292,4,'rule_dictionnary_printer',23),
(293,4,'problem',1151),
(296,4,'itiltemplate',23),
(297,4,'ticketrecurrent',23),
(298,4,'ticketcost',23),
(299,7,'change',132223),
(301,4,'ticketvalidation',15376),
(346,4,'project',1151),
(348,6,'project',1151),
(361,6,'state',0),
(362,7,'state',23),
(367,7,'knowbasecategory',23),
(373,6,'change',132223),
(375,6,'computer',3072),
(376,6,'monitor',3072),
(377,6,'software',3072),
(378,6,'networking',3072),
(379,6,'internet',0),
(380,6,'printer',3072),
(381,6,'peripheral',3072),
(382,6,'cartridge',0),
(383,6,'consumable',0),
(384,6,'phone',3072),
(386,6,'contact_enterprise',96),
(387,6,'document',127),
(388,6,'contract',96),
(389,6,'infocom',0),
(390,6,'knowbase',14359),
(391,6,'reservation',1055),
(392,6,'reports',1),
(393,6,'dropdown',0),
(394,6,'device',0),
(395,6,'typedoc',0),
(396,6,'link',0),
(397,6,'config',0),
(398,6,'rule_ticket',0),
(399,6,'rule_import',0),
(400,6,'rule_location',0),
(401,6,'rule_ldap',0),
(402,6,'rule_softwarecategories',0),
(403,6,'search_config',0),
(405,6,'profile',0),
(406,6,'user',1055),
(407,6,'group',1),
(408,6,'entity',33),
(409,6,'transfer',1),
(410,6,'logs',0),
(411,6,'reminder_public',151),
(412,6,'rssfeed_public',151),
(413,6,'bookmark_public',0),
(414,6,'backup',0),
(415,6,'ticket',2053),
(416,6,'followup',64535),
(417,6,'task',64535),
(421,6,'planning',1),
(422,4,'taskcategory',23),
(423,4,'tasktemplate',23),
(424,4,'cable_management',31),
(425,6,'statistic',1),
(426,6,'password_update',1),
(427,6,'show_group_hardware',0),
(428,6,'rule_dictionnary_software',0),
(429,6,'rule_dictionnary_dropdown',0),
(430,6,'budget',96),
(431,6,'notification',0),
(432,6,'rule_mailcollector',0),
(433,4,'state',23),
(435,6,'calendar',0),
(436,6,'slm',257),
(437,6,'rule_dictionnary_printer',0),
(438,6,'problem',1151),
(439,6,'knowbasecategory',0),
(440,7,'itilcategory',23),
(441,7,'location',23),
(442,6,'itiltemplate',1),
(443,6,'ticketrecurrent',1),
(444,6,'ticketcost',23),
(446,4,'change',132223),
(447,6,'ticketvalidation',3088),
(448,7,'computer',3967),
(449,7,'monitor',3967),
(450,7,'software',3967),
(451,7,'networking',3967),
(452,7,'internet',31),
(453,7,'printer',3967),
(454,7,'peripheral',3967),
(455,7,'cartridge',895),
(456,7,'consumable',895),
(457,7,'phone',3967),
(459,7,'contact_enterprise',97),
(460,7,'document',127),
(461,7,'contract',97),
(462,7,'infocom',0),
(463,7,'knowbase',14359),
(464,7,'reservation',1055),
(465,7,'reports',1),
(466,7,'dropdown',0),
(467,7,'device',0),
(468,7,'typedoc',0),
(469,7,'link',0),
(470,7,'config',0),
(471,7,'rule_ticket',1047),
(472,7,'rule_import',0),
(473,7,'rule_location',0),
(474,7,'rule_ldap',0),
(475,7,'rule_softwarecategories',0),
(476,7,'search_config',1024),
(478,7,'profile',0),
(479,7,'user',1055),
(480,7,'group',1),
(481,7,'entity',33),
(482,7,'transfer',1),
(483,7,'logs',1),
(484,7,'reminder_public',151),
(485,7,'rssfeed_public',151),
(486,7,'bookmark_public',0),
(487,7,'backup',0),
(488,7,'ticket',523295),
(489,7,'followup',64535),
(490,7,'task',64535),
(491,7,'queuednotification',0),
(492,7,'planning',3073),
(496,7,'statistic',1),
(497,7,'password_update',1),
(498,7,'show_group_hardware',0),
(499,7,'rule_dictionnary_software',0),
(500,7,'rule_dictionnary_dropdown',0),
(501,7,'budget',97),
(502,7,'notification',0),
(503,7,'rule_mailcollector',23),
(504,7,'changevalidation',1044),
(506,7,'calendar',23),
(507,7,'slm',279),
(508,7,'rule_dictionnary_printer',0),
(509,7,'problem',1151),
(511,6,'itilcategory',0),
(512,6,'location',0),
(513,7,'itiltemplate',23),
(514,7,'ticketrecurrent',1),
(515,7,'ticketcost',23),
(518,7,'ticketvalidation',15376),
(596,4,'license',255),
(598,6,'license',127),
(599,7,'license',127),
(604,4,'line',255),
(606,6,'line',127),
(607,7,'line',127),
(612,4,'lineoperator',119),
(614,6,'lineoperator',0),
(615,7,'lineoperator',23),
(620,4,'devicesimcard_pinpuk',0),
(622,6,'devicesimcard_pinpuk',0),
(623,7,'devicesimcard_pinpuk',3),
(628,4,'certificate',255),
(630,6,'certificate',127),
(631,7,'certificate',127),
(636,4,'datacenter',31),
(638,6,'datacenter',31),
(639,7,'datacenter',31),
(641,4,'rule_asset',1023),
(645,4,'personalization',3),
(647,6,'personalization',3),
(648,7,'personalization',3),
(654,6,'rule_asset',0),
(655,7,'rule_asset',0),
(660,4,'global_validation',0),
(662,6,'global_validation',0),
(663,7,'global_validation',0),
(667,4,'cluster',31),
(669,6,'cluster',31),
(670,7,'cluster',31),
(675,4,'externalevent',1055),
(677,6,'externalevent',1),
(678,7,'externalevent',31),
(683,4,'dashboard',23),
(685,6,'dashboard',0),
(686,7,'dashboard',0),
(691,4,'appliance',31),
(693,6,'appliance',31),
(694,7,'appliance',31),
(699,4,'inventory',3073),
(701,6,'inventory',0),
(702,7,'inventory',0),
(707,4,'pendingreason',31),
(709,6,'pendingreason',1),
(710,7,'pendingreason',1),
(715,4,'database',31),
(717,6,'database',31),
(718,7,'database',31),
(720,4,'rule_change',1047),
(723,4,'rule_problem',1047),
(729,4,'recurrentchange',31),
(731,6,'recurrentchange',1),
(732,7,'recurrentchange',1),
(737,4,'locked_field',6),
(739,6,'locked_field',0),
(740,7,'locked_field',0),
(745,4,'snmpcredential',31),
(747,6,'snmpcredential',0),
(748,7,'snmpcredential',0),
(753,4,'refusedequipment',19),
(755,6,'refusedequipment',0),
(756,7,'refusedequipment',0),
(761,4,'agent',19),
(763,6,'agent',0),
(764,7,'agent',0),
(769,4,'unmanaged',27),
(771,6,'unmanaged',0),
(772,7,'unmanaged',0),
(777,4,'system_logs',1),
(779,6,'system_logs',0),
(780,7,'system_logs',0),
(785,4,'form',31),
(787,6,'form',0),
(788,7,'form',0),
(793,4,'oauth_client',31),
(795,6,'oauth_client',0),
(796,7,'oauth_client',0),
(802,4,'asset_routers',1023),
(806,6,'asset_routers',1023),
(807,6,'rule_change',0),
(808,6,'rule_problem',0),
(809,7,'asset_routers',1023),
(810,7,'rule_change',0),
(811,7,'rule_problem',0),
(921,4,'defaultfilter',0),
(923,6,'defaultfilter',0),
(924,7,'defaultfilter',0),
(929,4,'asset_switches',1023),
(931,6,'asset_switches',1023),
(932,7,'asset_switches',1023),
(1143,4,'asset_swich',1023),
(1144,7,'asset_swich',1023),
(1145,6,'asset_swich',1023),
(1146,4,'asset_routerhuawei01',1023),
(1147,6,'asset_routerhuawei01',1023),
(1148,7,'asset_routerhuawei01',1023),
(1149,4,'asset_telefonoip',1023),
(1150,6,'asset_telefonoip',1023),
(1151,7,'asset_telefonoip',1023),
(1152,3,'asset_definition',1023),
(1153,4,'asset_definition',1023),
(1154,6,'glpi_asset_assetdefinition',1023),
(1155,7,'glpi_asset_assetdefinition',1023),
(1156,4,'glpi_asset_assetdefinition',1023),
(1157,6,'asset_definition',1023),
(1158,7,'asset_definition',1023),
(1160,4,'asset_switch',3871),
(1163,6,'asset_switch',3871),
(1164,7,'asset_switch',3871),
(1166,6,'glpi_customasset_routersasset',1023),
(1167,7,'glpi_customasset_routersasset',1023),
(1168,4,'glpi_customasset_routersasset',1023),
(1169,6,'glpi_customasset_switchasset',1023),
(1170,7,'glpi_customasset_switchasset',1023),
(1171,4,'glpi_customasset_switchasset',1023),
(1172,6,'glpi_customasset_switchesasset',1023),
(1173,7,'glpi_customasset_switchesasset',1023),
(1174,4,'glpi_customasset_switchesasset',1023),
(1175,6,'glpi_customasset_telefonoipasset',1023),
(1176,7,'glpi_customasset_telefonoipasset',1023),
(1177,4,'glpi_customasset_telefonoipasset',1023),
(1181,4,'asset_cables',3871),
(1182,6,'asset_cables',3871),
(1183,7,'asset_cables',3871);
/*!40000 ALTER TABLE `glpi_profilerights` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

