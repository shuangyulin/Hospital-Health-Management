-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springbootf73c0283
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springbootf73c0283`
--

/*!40000 DROP DATABASE IF EXISTS `springbootf73c0283`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springbootf73c0283` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springbootf73c0283`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='关于我们';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2025-06-01 14:38:14','关于我们','ABOUT US','当你设想门外是寒冷可怕的世界时，你还应该开门出去看看，是否真的如此。如果你有信心，你对前途就不犹豫了。如果你有勇气，你就不怕前途是否有困难或危险了每个人心中都应有两盏灯，一盏是希望的灯，一盏是勇气的灯。有了这两盏灯，我们就不怕海上的黑暗和风涛的险恶了。人的一生很像是在雾中行走。远远望去，只是迷蒙一片，辨不出方向和吉凶。可是，当你鼓起勇气，放下恐惧和怀疑，一步一步向前走去的时候，你就会发现，每走一步，你都能把下一步路看得清楚一点。“往前走，别站在远远的地方观望！”你就可以找到你的方向。','upload/aboutus_picture1.jpg','upload/aboutus_picture2.jpg','upload/aboutus_picture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户头像',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户名',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康咨询';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2025-06-01 14:38:14',1,1,'提问1','回复1',1,1,'用户头像1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2025-06-01 14:38:14',2,2,'提问2','回复2',2,2,'用户头像2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2025-06-01 14:38:14',3,3,'提问3','回复3',3,3,'用户头像3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2025-06-01 14:38:14',4,4,'提问4','回复4',4,4,'用户头像4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2025-06-01 14:38:14',5,5,'提问5','回复5',5,5,'用户头像5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2025-06-01 14:38:14',6,6,'提问6','回复6',6,6,'用户头像6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2025-06-01 14:38:14',7,7,'提问7','回复7',7,7,'用户头像7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2025-06-01 14:38:14',8,8,'提问8','回复8',8,8,'用户头像8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjiankangwenzhang`
--

DROP TABLE IF EXISTS `discussjiankangwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjiankangwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康文章评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjiankangwenzhang`
--

LOCK TABLES `discussjiankangwenzhang` WRITE;
/*!40000 ALTER TABLE `discussjiankangwenzhang` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjiankangwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `istop` int(11) DEFAULT '0' COMMENT '是否置顶',
  `toptime` datetime DEFAULT NULL COMMENT '置顶时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `isanon` int(11) DEFAULT '0' COMMENT '是否匿名(1:是,0:否)',
  `delflag` int(11) DEFAULT '0' COMMENT '是否删除(1:是,0:否)',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `forum_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `forumtype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康社区';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2025-06-01 14:38:14','帖子标题1','帖子内容1',0,1,'用户名1','upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg','开放',0,'2025-06-01 22:38:14','分类名称1','upload/forum_cover1.jpg,upload/forum_cover2.jpg,upload/forum_cover3.jpg',1,0),(2,'2025-06-01 14:38:14','帖子标题2','帖子内容2',0,2,'用户名2','upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg','开放',0,'2025-06-01 22:38:14','分类名称2','upload/forum_cover2.jpg,upload/forum_cover3.jpg,upload/forum_cover4.jpg',2,0),(3,'2025-06-01 14:38:14','帖子标题3','帖子内容3',0,3,'用户名3','upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg','开放',0,'2025-06-01 22:38:14','分类名称3','upload/forum_cover3.jpg,upload/forum_cover4.jpg,upload/forum_cover5.jpg',3,0),(4,'2025-06-01 14:38:14','帖子标题4','帖子内容4',0,4,'用户名4','upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg','开放',0,'2025-06-01 22:38:14','分类名称4','upload/forum_cover4.jpg,upload/forum_cover5.jpg,upload/forum_cover6.jpg',4,0),(5,'2025-06-01 14:38:14','帖子标题5','帖子内容5',0,5,'用户名5','upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg','开放',0,'2025-06-01 22:38:14','分类名称5','upload/forum_cover5.jpg,upload/forum_cover6.jpg,upload/forum_cover7.jpg',5,0),(6,'2025-06-01 14:38:14','帖子标题6','帖子内容6',0,6,'用户名6','upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg','开放',0,'2025-06-01 22:38:14','分类名称6','upload/forum_cover6.jpg,upload/forum_cover7.jpg,upload/forum_cover8.jpg',6,0),(7,'2025-06-01 14:38:14','帖子标题7','帖子内容7',0,7,'用户名7','upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg','开放',0,'2025-06-01 22:38:14','分类名称7','upload/forum_cover7.jpg,upload/forum_cover8.jpg,upload/forum_cover1.jpg',7,0),(8,'2025-06-01 14:38:14','帖子标题8','帖子内容8',0,8,'用户名8','upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg','开放',0,'2025-06-01 22:38:14','分类名称8','upload/forum_cover8.jpg,upload/forum_cover1.jpg,upload/forum_cover2.jpg',8,0);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumreport`
--

DROP TABLE IF EXISTS `forumreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumreport` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `forumid` bigint(20) DEFAULT NULL COMMENT '论坛id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `userid` bigint(20) NOT NULL COMMENT '举报用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '举报用户名',
  `reporteduserid` bigint(20) NOT NULL COMMENT '被举报用户id',
  `reportedusername` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '被举报用户名',
  `reason` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报原因',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片补充',
  `handleadvise` longtext COLLATE utf8mb4_unicode_ci COMMENT '处理建议',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '处理中' COMMENT '状态',
  `reporttype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '主题帖举报' COMMENT '举报类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康社区举报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumreport`
--

LOCK TABLES `forumreport` WRITE;
/*!40000 ALTER TABLE `forumreport` DISABLE KEYS */;
INSERT INTO `forumreport` VALUES (1,'2025-06-01 14:38:14',1,'帖子标题1',1,'举报用户名1',1,'被举报用户名1','举报原因1','upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg','处理建议1','处理中','主题帖举报'),(2,'2025-06-01 14:38:14',2,'帖子标题2',2,'举报用户名2',2,'被举报用户名2','举报原因2','upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg','处理建议2','处理中','主题帖举报'),(3,'2025-06-01 14:38:14',3,'帖子标题3',3,'举报用户名3',3,'被举报用户名3','举报原因3','upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg','处理建议3','处理中','主题帖举报'),(4,'2025-06-01 14:38:14',4,'帖子标题4',4,'举报用户名4',4,'被举报用户名4','举报原因4','upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg','处理建议4','处理中','主题帖举报'),(5,'2025-06-01 14:38:14',5,'帖子标题5',5,'举报用户名5',5,'被举报用户名5','举报原因5','upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg','处理建议5','处理中','主题帖举报'),(6,'2025-06-01 14:38:14',6,'帖子标题6',6,'举报用户名6',6,'被举报用户名6','举报原因6','upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg','处理建议6','处理中','主题帖举报'),(7,'2025-06-01 14:38:14',7,'帖子标题7',7,'举报用户名7',7,'被举报用户名7','举报原因7','upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg','处理建议7','处理中','主题帖举报'),(8,'2025-06-01 14:38:14',8,'帖子标题8',8,'举报用户名8',8,'被举报用户名8','举报原因8','upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg','处理建议8','处理中','主题帖举报');
/*!40000 ALTER TABLE `forumreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumtype`
--

DROP TABLE IF EXISTS `forumtype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumtype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `forumtype_tm0l` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康社区类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumtype`
--

LOCK TABLES `forumtype` WRITE;
/*!40000 ALTER TABLE `forumtype` DISABLE KEYS */;
INSERT INTO `forumtype` VALUES (1,'2025-06-01 14:38:14','分类名称1'),(2,'2025-06-01 14:38:14','分类名称2'),(3,'2025-06-01 14:38:14','分类名称3'),(4,'2025-06-01 14:38:14','分类名称4'),(5,'2025-06-01 14:38:14','分类名称5'),(6,'2025-06-01 14:38:14','分类名称6'),(7,'2025-06-01 14:38:14','分类名称7'),(8,'2025-06-01 14:38:14','分类名称8');
/*!40000 ALTER TABLE `forumtype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huanzhe`
--

DROP TABLE IF EXISTS `huanzhe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huanzhe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '患者账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `huanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '头像',
  `huanzhedianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者电话',
  `zhuzhi` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '住址',
  `jiashudianhua` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '家属电话',
  PRIMARY KEY (`id`),
  UNIQUE KEY `huanzhezhanghao` (`huanzhezhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='患者';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huanzhe`
--

LOCK TABLES `huanzhe` WRITE;
/*!40000 ALTER TABLE `huanzhe` DISABLE KEYS */;
INSERT INTO `huanzhe` VALUES (11,'2025-06-01 14:38:14','患者账号1','ED5wLgc3Mnw=','患者姓名1','男',1,'upload/huanzhe_touxiang1.jpg','13823888881','住址1','13823888881'),(12,'2025-06-01 14:38:14','患者账号2','ED5wLgc3Mnw=','患者姓名2','男',2,'upload/huanzhe_touxiang2.jpg','13823888882','住址2','13823888882'),(13,'2025-06-01 14:38:14','患者账号3','ED5wLgc3Mnw=','患者姓名3','男',3,'upload/huanzhe_touxiang3.jpg','13823888883','住址3','13823888883'),(14,'2025-06-01 14:38:14','患者账号4','ED5wLgc3Mnw=','患者姓名4','男',4,'upload/huanzhe_touxiang4.jpg','13823888884','住址4','13823888884'),(15,'2025-06-01 14:38:14','患者账号5','ED5wLgc3Mnw=','患者姓名5','男',5,'upload/huanzhe_touxiang5.jpg','13823888885','住址5','13823888885'),(16,'2025-06-01 14:38:14','患者账号6','ED5wLgc3Mnw=','患者姓名6','男',6,'upload/huanzhe_touxiang6.jpg','13823888886','住址6','13823888886'),(17,'2025-06-01 14:38:14','患者账号7','ED5wLgc3Mnw=','患者姓名7','男',7,'upload/huanzhe_touxiang7.jpg','13823888887','住址7','13823888887'),(18,'2025-06-01 14:38:14','患者账号8','ED5wLgc3Mnw=','患者姓名8','男',8,'upload/huanzhe_touxiang8.jpg','13823888888','住址8','13823888888');
/*!40000 ALTER TABLE `huanzhe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangdangan`
--

DROP TABLE IF EXISTS `jiankangdangan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangdangan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者账号',
  `huanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者姓名',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `chuangjianshijian` date DEFAULT NULL COMMENT '创建时间',
  `danganmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '档案名称',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `danganneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '档案内容',
  `gengxinshijian` datetime DEFAULT NULL COMMENT '更新时间',
  `wangbingshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '往病史',
  `guominshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '过敏史',
  `jiazubingshi` longtext COLLATE utf8mb4_unicode_ci COMMENT '家族病史',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康档案';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangdangan`
--

LOCK TABLES `jiankangdangan` WRITE;
/*!40000 ALTER TABLE `jiankangdangan` DISABLE KEYS */;
INSERT INTO `jiankangdangan` VALUES (1,'2025-06-01 14:38:14','患者账号1','患者姓名1','年龄1','性别1','2025-06-01','档案名称1','upload/jiankangdangan_touxiang1.jpg,upload/jiankangdangan_touxiang2.jpg,upload/jiankangdangan_touxiang3.jpg','档案内容1','2025-06-01 22:38:14','往病史1','过敏史1','家族病史1'),(2,'2025-06-01 14:38:14','患者账号2','患者姓名2','年龄2','性别2','2025-06-01','档案名称2','upload/jiankangdangan_touxiang2.jpg,upload/jiankangdangan_touxiang3.jpg,upload/jiankangdangan_touxiang4.jpg','档案内容2','2025-06-01 22:38:14','往病史2','过敏史2','家族病史2'),(3,'2025-06-01 14:38:14','患者账号3','患者姓名3','年龄3','性别3','2025-06-01','档案名称3','upload/jiankangdangan_touxiang3.jpg,upload/jiankangdangan_touxiang4.jpg,upload/jiankangdangan_touxiang5.jpg','档案内容3','2025-06-01 22:38:14','往病史3','过敏史3','家族病史3'),(4,'2025-06-01 14:38:14','患者账号4','患者姓名4','年龄4','性别4','2025-06-01','档案名称4','upload/jiankangdangan_touxiang4.jpg,upload/jiankangdangan_touxiang5.jpg,upload/jiankangdangan_touxiang6.jpg','档案内容4','2025-06-01 22:38:14','往病史4','过敏史4','家族病史4'),(5,'2025-06-01 14:38:14','患者账号5','患者姓名5','年龄5','性别5','2025-06-01','档案名称5','upload/jiankangdangan_touxiang5.jpg,upload/jiankangdangan_touxiang6.jpg,upload/jiankangdangan_touxiang7.jpg','档案内容5','2025-06-01 22:38:14','往病史5','过敏史5','家族病史5'),(6,'2025-06-01 14:38:14','患者账号6','患者姓名6','年龄6','性别6','2025-06-01','档案名称6','upload/jiankangdangan_touxiang6.jpg,upload/jiankangdangan_touxiang7.jpg,upload/jiankangdangan_touxiang8.jpg','档案内容6','2025-06-01 22:38:14','往病史6','过敏史6','家族病史6'),(7,'2025-06-01 14:38:14','患者账号7','患者姓名7','年龄7','性别7','2025-06-01','档案名称7','upload/jiankangdangan_touxiang7.jpg,upload/jiankangdangan_touxiang8.jpg,upload/jiankangdangan_touxiang1.jpg','档案内容7','2025-06-01 22:38:14','往病史7','过敏史7','家族病史7'),(8,'2025-06-01 14:38:14','患者账号8','患者姓名8','年龄8','性别8','2025-06-01','档案名称8','upload/jiankangdangan_touxiang8.jpg,upload/jiankangdangan_touxiang1.jpg,upload/jiankangdangan_touxiang2.jpg','档案内容8','2025-06-01 22:38:14','往病史8','过敏史8','家族病史8');
/*!40000 ALTER TABLE `jiankangdangan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangfenlei`
--

DROP TABLE IF EXISTS `jiankangfenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangfenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiankangfenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '健康分类',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiankangfenlei` (`jiankangfenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangfenlei`
--

LOCK TABLES `jiankangfenlei` WRITE;
/*!40000 ALTER TABLE `jiankangfenlei` DISABLE KEYS */;
INSERT INTO `jiankangfenlei` VALUES (1,'2025-06-01 14:38:14','健康分类1'),(2,'2025-06-01 14:38:14','健康分类2'),(3,'2025-06-01 14:38:14','健康分类3'),(4,'2025-06-01 14:38:14','健康分类4'),(5,'2025-06-01 14:38:14','健康分类5'),(6,'2025-06-01 14:38:14','健康分类6'),(7,'2025-06-01 14:38:14','健康分类7'),(8,'2025-06-01 14:38:14','健康分类8');
/*!40000 ALTER TABLE `jiankangfenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangpinggu`
--

DROP TABLE IF EXISTS `jiankangpinggu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangpinggu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pinggubiaoti` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评估标题',
  `pingguqingkuang` longtext COLLATE utf8mb4_unicode_ci COMMENT '评估情况',
  `yundongjianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '运动建议',
  `yinshijianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '饮食建议',
  `pinggushijian` datetime DEFAULT NULL COMMENT '评估时间',
  `huanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者账号',
  `huanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者姓名',
  `danganmingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '档案名称',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康评估';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangpinggu`
--

LOCK TABLES `jiankangpinggu` WRITE;
/*!40000 ALTER TABLE `jiankangpinggu` DISABLE KEYS */;
INSERT INTO `jiankangpinggu` VALUES (1,'2025-06-01 14:38:14','评估标题1','评估情况1','运动建议1','饮食建议1','2025-06-01 22:38:14','患者账号1','患者姓名1','档案名称1','upload/jiankangpinggu_touxiang1.jpg,upload/jiankangpinggu_touxiang2.jpg,upload/jiankangpinggu_touxiang3.jpg'),(2,'2025-06-01 14:38:14','评估标题2','评估情况2','运动建议2','饮食建议2','2025-06-01 22:38:14','患者账号2','患者姓名2','档案名称2','upload/jiankangpinggu_touxiang2.jpg,upload/jiankangpinggu_touxiang3.jpg,upload/jiankangpinggu_touxiang4.jpg'),(3,'2025-06-01 14:38:14','评估标题3','评估情况3','运动建议3','饮食建议3','2025-06-01 22:38:14','患者账号3','患者姓名3','档案名称3','upload/jiankangpinggu_touxiang3.jpg,upload/jiankangpinggu_touxiang4.jpg,upload/jiankangpinggu_touxiang5.jpg'),(4,'2025-06-01 14:38:14','评估标题4','评估情况4','运动建议4','饮食建议4','2025-06-01 22:38:14','患者账号4','患者姓名4','档案名称4','upload/jiankangpinggu_touxiang4.jpg,upload/jiankangpinggu_touxiang5.jpg,upload/jiankangpinggu_touxiang6.jpg'),(5,'2025-06-01 14:38:14','评估标题5','评估情况5','运动建议5','饮食建议5','2025-06-01 22:38:14','患者账号5','患者姓名5','档案名称5','upload/jiankangpinggu_touxiang5.jpg,upload/jiankangpinggu_touxiang6.jpg,upload/jiankangpinggu_touxiang7.jpg'),(6,'2025-06-01 14:38:14','评估标题6','评估情况6','运动建议6','饮食建议6','2025-06-01 22:38:14','患者账号6','患者姓名6','档案名称6','upload/jiankangpinggu_touxiang6.jpg,upload/jiankangpinggu_touxiang7.jpg,upload/jiankangpinggu_touxiang8.jpg'),(7,'2025-06-01 14:38:14','评估标题7','评估情况7','运动建议7','饮食建议7','2025-06-01 22:38:14','患者账号7','患者姓名7','档案名称7','upload/jiankangpinggu_touxiang7.jpg,upload/jiankangpinggu_touxiang8.jpg,upload/jiankangpinggu_touxiang1.jpg'),(8,'2025-06-01 14:38:14','评估标题8','评估情况8','运动建议8','饮食建议8','2025-06-01 22:38:14','患者账号8','患者姓名8','档案名称8','upload/jiankangpinggu_touxiang8.jpg,upload/jiankangpinggu_touxiang1.jpg,upload/jiankangpinggu_touxiang2.jpg');
/*!40000 ALTER TABLE `jiankangpinggu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangshipin`
--

DROP TABLE IF EXISTS `jiankangshipin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangshipin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `jianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `shipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '视频',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `neirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `jiankangfenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '健康分类',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康视频';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangshipin`
--

LOCK TABLES `jiankangshipin` WRITE;
/*!40000 ALTER TABLE `jiankangshipin` DISABLE KEYS */;
INSERT INTO `jiankangshipin` VALUES (1,'2025-06-01 14:38:14','标题1','简介1','','2025-06-01','upload/jiankangshipin_fengmian1.jpg,upload/jiankangshipin_fengmian2.jpg,upload/jiankangshipin_fengmian3.jpg','内容1','健康分类1',1,1,'2025-06-01 22:38:14',1,1),(2,'2025-06-01 14:38:14','标题2','简介2','','2025-06-01','upload/jiankangshipin_fengmian2.jpg,upload/jiankangshipin_fengmian3.jpg,upload/jiankangshipin_fengmian4.jpg','内容2','健康分类2',2,2,'2025-06-01 22:38:14',2,2),(3,'2025-06-01 14:38:14','标题3','简介3','','2025-06-01','upload/jiankangshipin_fengmian3.jpg,upload/jiankangshipin_fengmian4.jpg,upload/jiankangshipin_fengmian5.jpg','内容3','健康分类3',3,3,'2025-06-01 22:38:14',3,3),(4,'2025-06-01 14:38:14','标题4','简介4','','2025-06-01','upload/jiankangshipin_fengmian4.jpg,upload/jiankangshipin_fengmian5.jpg,upload/jiankangshipin_fengmian6.jpg','内容4','健康分类4',4,4,'2025-06-01 22:38:14',4,4),(5,'2025-06-01 14:38:14','标题5','简介5','','2025-06-01','upload/jiankangshipin_fengmian5.jpg,upload/jiankangshipin_fengmian6.jpg,upload/jiankangshipin_fengmian7.jpg','内容5','健康分类5',5,5,'2025-06-01 22:38:14',5,5),(6,'2025-06-01 14:38:14','标题6','简介6','','2025-06-01','upload/jiankangshipin_fengmian6.jpg,upload/jiankangshipin_fengmian7.jpg,upload/jiankangshipin_fengmian8.jpg','内容6','健康分类6',6,6,'2025-06-01 22:38:14',6,6),(7,'2025-06-01 14:38:14','标题7','简介7','','2025-06-01','upload/jiankangshipin_fengmian7.jpg,upload/jiankangshipin_fengmian8.jpg,upload/jiankangshipin_fengmian1.jpg','内容7','健康分类7',7,7,'2025-06-01 22:38:14',7,7),(8,'2025-06-01 14:38:14','标题8','简介8','','2025-06-01','upload/jiankangshipin_fengmian8.jpg,upload/jiankangshipin_fengmian1.jpg,upload/jiankangshipin_fengmian2.jpg','内容8','健康分类8',8,8,'2025-06-01 22:38:14',8,8);
/*!40000 ALTER TABLE `jiankangshipin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangshuju`
--

DROP TABLE IF EXISTS `jiankangshuju`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangshuju` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huanzhexingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者姓名',
  `shijian` date DEFAULT NULL COMMENT '时间',
  `shengao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '身高(m)',
  `tizhong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '体重(kg)',
  `zuoyanshili` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '左眼视力',
  `youyanshili` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '右眼视力',
  `xuetang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '血糖(mmol/L)',
  `shuzhangya` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '舒张压(kpa)',
  `shousuoya` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收缩压(kpa)',
  `huanzhezhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '患者账号',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `baogaotupian` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '报告图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康数据';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangshuju`
--

LOCK TABLES `jiankangshuju` WRITE;
/*!40000 ALTER TABLE `jiankangshuju` DISABLE KEYS */;
INSERT INTO `jiankangshuju` VALUES (1,'2025-06-01 14:38:14','患者姓名1','2025-06-01','身高(m)1','体重(kg)1','左眼视力1','右眼视力1','血糖(mmol/L)1','舒张压(kpa)1','收缩压(kpa)1','患者账号1','年龄1','性别1','upload/jiankangshuju_baogaotupian1.jpg,upload/jiankangshuju_baogaotupian2.jpg,upload/jiankangshuju_baogaotupian3.jpg'),(2,'2025-06-01 14:38:14','患者姓名2','2025-06-01','身高(m)2','体重(kg)2','左眼视力2','右眼视力2','血糖(mmol/L)2','舒张压(kpa)2','收缩压(kpa)2','患者账号2','年龄2','性别2','upload/jiankangshuju_baogaotupian2.jpg,upload/jiankangshuju_baogaotupian3.jpg,upload/jiankangshuju_baogaotupian4.jpg'),(3,'2025-06-01 14:38:14','患者姓名3','2025-06-01','身高(m)3','体重(kg)3','左眼视力3','右眼视力3','血糖(mmol/L)3','舒张压(kpa)3','收缩压(kpa)3','患者账号3','年龄3','性别3','upload/jiankangshuju_baogaotupian3.jpg,upload/jiankangshuju_baogaotupian4.jpg,upload/jiankangshuju_baogaotupian5.jpg'),(4,'2025-06-01 14:38:14','患者姓名4','2025-06-01','身高(m)4','体重(kg)4','左眼视力4','右眼视力4','血糖(mmol/L)4','舒张压(kpa)4','收缩压(kpa)4','患者账号4','年龄4','性别4','upload/jiankangshuju_baogaotupian4.jpg,upload/jiankangshuju_baogaotupian5.jpg,upload/jiankangshuju_baogaotupian6.jpg'),(5,'2025-06-01 14:38:14','患者姓名5','2025-06-01','身高(m)5','体重(kg)5','左眼视力5','右眼视力5','血糖(mmol/L)5','舒张压(kpa)5','收缩压(kpa)5','患者账号5','年龄5','性别5','upload/jiankangshuju_baogaotupian5.jpg,upload/jiankangshuju_baogaotupian6.jpg,upload/jiankangshuju_baogaotupian7.jpg'),(6,'2025-06-01 14:38:14','患者姓名6','2025-06-01','身高(m)6','体重(kg)6','左眼视力6','右眼视力6','血糖(mmol/L)6','舒张压(kpa)6','收缩压(kpa)6','患者账号6','年龄6','性别6','upload/jiankangshuju_baogaotupian6.jpg,upload/jiankangshuju_baogaotupian7.jpg,upload/jiankangshuju_baogaotupian8.jpg'),(7,'2025-06-01 14:38:14','患者姓名7','2025-06-01','身高(m)7','体重(kg)7','左眼视力7','右眼视力7','血糖(mmol/L)7','舒张压(kpa)7','收缩压(kpa)7','患者账号7','年龄7','性别7','upload/jiankangshuju_baogaotupian7.jpg,upload/jiankangshuju_baogaotupian8.jpg,upload/jiankangshuju_baogaotupian1.jpg'),(8,'2025-06-01 14:38:14','患者姓名8','2025-06-01','身高(m)8','体重(kg)8','左眼视力8','右眼视力8','血糖(mmol/L)8','舒张压(kpa)8','收缩压(kpa)8','患者账号8','年龄8','性别8','upload/jiankangshuju_baogaotupian8.jpg,upload/jiankangshuju_baogaotupian1.jpg,upload/jiankangshuju_baogaotupian2.jpg');
/*!40000 ALTER TABLE `jiankangshuju` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangwenzhang`
--

DROP TABLE IF EXISTS `jiankangwenzhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangwenzhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `jiankangfenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '健康分类',
  `fengmiantupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面图片',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  `faburen` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `laiyuan` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '来源',
  `neirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康文章';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangwenzhang`
--

LOCK TABLES `jiankangwenzhang` WRITE;
/*!40000 ALTER TABLE `jiankangwenzhang` DISABLE KEYS */;
INSERT INTO `jiankangwenzhang` VALUES (1,'2025-06-01 14:38:14','标题1','健康分类1','upload/jiankangwenzhang_fengmiantupian1.jpg,upload/jiankangwenzhang_fengmiantupian2.jpg,upload/jiankangwenzhang_fengmiantupian3.jpg','2025-06-01','管理员','来源1','内容1',1,1,'2025-06-01 22:38:14',1,0,1),(2,'2025-06-01 14:38:14','标题2','健康分类2','upload/jiankangwenzhang_fengmiantupian2.jpg,upload/jiankangwenzhang_fengmiantupian3.jpg,upload/jiankangwenzhang_fengmiantupian4.jpg','2025-06-01','管理员','来源2','内容2',2,2,'2025-06-01 22:38:14',2,0,2),(3,'2025-06-01 14:38:14','标题3','健康分类3','upload/jiankangwenzhang_fengmiantupian3.jpg,upload/jiankangwenzhang_fengmiantupian4.jpg,upload/jiankangwenzhang_fengmiantupian5.jpg','2025-06-01','管理员','来源3','内容3',3,3,'2025-06-01 22:38:14',3,0,3),(4,'2025-06-01 14:38:14','标题4','健康分类4','upload/jiankangwenzhang_fengmiantupian4.jpg,upload/jiankangwenzhang_fengmiantupian5.jpg,upload/jiankangwenzhang_fengmiantupian6.jpg','2025-06-01','管理员','来源4','内容4',4,4,'2025-06-01 22:38:14',4,0,4),(5,'2025-06-01 14:38:14','标题5','健康分类5','upload/jiankangwenzhang_fengmiantupian5.jpg,upload/jiankangwenzhang_fengmiantupian6.jpg,upload/jiankangwenzhang_fengmiantupian7.jpg','2025-06-01','管理员','来源5','内容5',5,5,'2025-06-01 22:38:14',5,0,5),(6,'2025-06-01 14:38:14','标题6','健康分类6','upload/jiankangwenzhang_fengmiantupian6.jpg,upload/jiankangwenzhang_fengmiantupian7.jpg,upload/jiankangwenzhang_fengmiantupian8.jpg','2025-06-01','管理员','来源6','内容6',6,6,'2025-06-01 22:38:14',6,0,6),(7,'2025-06-01 14:38:14','标题7','健康分类7','upload/jiankangwenzhang_fengmiantupian7.jpg,upload/jiankangwenzhang_fengmiantupian8.jpg,upload/jiankangwenzhang_fengmiantupian1.jpg','2025-06-01','管理员','来源7','内容7',7,7,'2025-06-01 22:38:14',7,0,7),(8,'2025-06-01 14:38:14','标题8','健康分类8','upload/jiankangwenzhang_fengmiantupian8.jpg,upload/jiankangwenzhang_fengmiantupian1.jpg,upload/jiankangwenzhang_fengmiantupian2.jpg','2025-06-01','管理员','来源8','内容8',8,8,'2025-06-01 22:38:14',8,0,8);
/*!40000 ALTER TABLE `jiankangwenzhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `popupremind`
--

DROP TABLE IF EXISTS `popupremind`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popupremind` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '发布人id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '个人' COMMENT '类型',
  `brief` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `remindtime` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `popupremind`
--

LOCK TABLES `popupremind` WRITE;
/*!40000 ALTER TABLE `popupremind` DISABLE KEYS */;
INSERT INTO `popupremind` VALUES (1,'2025-06-01 14:38:14',1,'标题1','个人','简介1','内容1','2025-06-01 22:38:14'),(2,'2025-06-01 14:38:14',2,'标题2','个人','简介2','内容2','2025-06-01 22:38:14'),(3,'2025-06-01 14:38:14',3,'标题3','个人','简介3','内容3','2025-06-01 22:38:14'),(4,'2025-06-01 14:38:14',4,'标题4','个人','简介4','内容4','2025-06-01 22:38:14'),(5,'2025-06-01 14:38:14',5,'标题5','个人','简介5','内容5','2025-06-01 22:38:14'),(6,'2025-06-01 14:38:14',6,'标题6','个人','简介6','内容6','2025-06-01 22:38:14'),(7,'2025-06-01 14:38:14',7,'标题7','个人','简介7','内容7','2025-06-01 22:38:14'),(8,'2025-06-01 14:38:14',8,'标题8','个人','简介8','内容8','2025-06-01 22:38:14');
/*!40000 ALTER TABLE `popupremind` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2025-06-01 14:38:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-05 14:32:37
