-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl1334613
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl1334613`
--

/*!40000 DROP DATABASE IF EXISTS `cl1334613`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl1334613` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl1334613`;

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
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjingdianxinxi`
--

DROP TABLE IF EXISTS `discussjingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='景点信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjingdianxinxi`
--

LOCK TABLES `discussjingdianxinxi` WRITE;
/*!40000 ALTER TABLE `discussjingdianxinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjiudianxinxi`
--

DROP TABLE IF EXISTS `discussjiudianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjiudianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='酒店信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjiudianxinxi`
--

LOCK TABLES `discussjiudianxinxi` WRITE;
/*!40000 ALTER TABLE `discussjiudianxinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjiudianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gonglveleixing`
--

DROP TABLE IF EXISTS `gonglveleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gonglveleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonglveleixing` varchar(200) NOT NULL COMMENT '攻略类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `gonglveleixing` (`gonglveleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='攻略类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gonglveleixing`
--

LOCK TABLES `gonglveleixing` WRITE;
/*!40000 ALTER TABLE `gonglveleixing` DISABLE KEYS */;
INSERT INTO `gonglveleixing` VALUES (111,'2024-02-05 13:53:27','攻略类型1'),(112,'2024-02-05 13:53:27','攻略类型2'),(113,'2024-02-05 13:53:27','攻略类型3'),(114,'2024-02-05 13:53:27','攻略类型4'),(115,'2024-02-05 13:53:27','攻略类型5'),(116,'2024-02-05 13:53:27','攻略类型6');
/*!40000 ALTER TABLE `gonglveleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingdianleixing`
--

DROP TABLE IF EXISTS `jingdianleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingdianleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianleixing` varchar(200) NOT NULL COMMENT '景点类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jingdianleixing` (`jingdianleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='景点类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingdianleixing`
--

LOCK TABLES `jingdianleixing` WRITE;
/*!40000 ALTER TABLE `jingdianleixing` DISABLE KEYS */;
INSERT INTO `jingdianleixing` VALUES (41,'2024-02-05 13:53:27','景点类型1'),(42,'2024-02-05 13:53:27','景点类型2'),(43,'2024-02-05 13:53:27','景点类型3'),(44,'2024-02-05 13:53:27','景点类型4'),(45,'2024-02-05 13:53:27','景点类型5'),(46,'2024-02-05 13:53:27','景点类型6');
/*!40000 ALTER TABLE `jingdianleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingdianxinxi`
--

DROP TABLE IF EXISTS `jingdianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingdianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingdianmingcheng` varchar(200) NOT NULL COMMENT '景点名称',
  `jingdiantupian` longtext COMMENT '景点图片',
  `menpiaojiage` double NOT NULL COMMENT '门票价格',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `jingdianleixing` varchar(200) DEFAULT NULL COMMENT '景点类型',
  `kaifangshijian` varchar(200) DEFAULT NULL COMMENT '开放时间',
  `luxiantuijian` longtext COMMENT '路线推荐',
  `jingdianjieshao` longtext COMMENT '景点介绍',
  `jingdiandizhi` varchar(200) DEFAULT NULL COMMENT '景点地址',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  `yunyingshangzhanghao` varchar(200) DEFAULT NULL COMMENT '运营商账号',
  `yunyingshangxingming` varchar(200) DEFAULT NULL COMMENT '运营商姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='景点信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingdianxinxi`
--

LOCK TABLES `jingdianxinxi` WRITE;
/*!40000 ALTER TABLE `jingdianxinxi` DISABLE KEYS */;
INSERT INTO `jingdianxinxi` VALUES (51,'2024-02-05 13:53:27','景点名称1','file/jingdianxinxiJingdiantupian1.jpg,file/jingdianxinxiJingdiantupian2.jpg,file/jingdianxinxiJingdiantupian3.jpg',1,1,'景点类型1','开放时间1','路线推荐1','景点介绍1','景点地址1',1,'2024-02-05 21:53:27',1,'运营商账号1','运营商姓名1','是',''),(52,'2024-02-05 13:53:27','景点名称2','file/jingdianxinxiJingdiantupian2.jpg,file/jingdianxinxiJingdiantupian3.jpg,file/jingdianxinxiJingdiantupian4.jpg',2,2,'景点类型2','开放时间2','路线推荐2','景点介绍2','景点地址2',2,'2024-02-05 21:53:27',2,'运营商账号2','运营商姓名2','是',''),(53,'2024-02-05 13:53:27','景点名称3','file/jingdianxinxiJingdiantupian3.jpg,file/jingdianxinxiJingdiantupian4.jpg,file/jingdianxinxiJingdiantupian5.jpg',3,3,'景点类型3','开放时间3','路线推荐3','景点介绍3','景点地址3',3,'2024-02-05 21:53:27',3,'运营商账号3','运营商姓名3','是',''),(54,'2024-02-05 13:53:27','景点名称4','file/jingdianxinxiJingdiantupian4.jpg,file/jingdianxinxiJingdiantupian5.jpg,file/jingdianxinxiJingdiantupian6.jpg',4,4,'景点类型4','开放时间4','路线推荐4','景点介绍4','景点地址4',4,'2024-02-05 21:53:27',4,'运营商账号4','运营商姓名4','是',''),(55,'2024-02-05 13:53:27','景点名称5','file/jingdianxinxiJingdiantupian5.jpg,file/jingdianxinxiJingdiantupian6.jpg,file/jingdianxinxiJingdiantupian7.jpg',5,5,'景点类型5','开放时间5','路线推荐5','景点介绍5','景点地址5',5,'2024-02-05 21:53:27',5,'运营商账号5','运营商姓名5','是',''),(56,'2024-02-05 13:53:27','景点名称6','file/jingdianxinxiJingdiantupian6.jpg,file/jingdianxinxiJingdiantupian7.jpg,file/jingdianxinxiJingdiantupian8.jpg',6,6,'景点类型6','开放时间6','路线推荐6','景点介绍6','景点地址6',6,'2024-02-05 21:53:27',6,'运营商账号6','运营商姓名6','是','');
/*!40000 ALTER TABLE `jingdianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudianleixing`
--

DROP TABLE IF EXISTS `jiudianleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudianleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiudianleixing` varchar(200) NOT NULL COMMENT '酒店类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiudianleixing` (`jiudianleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='酒店类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudianleixing`
--

LOCK TABLES `jiudianleixing` WRITE;
/*!40000 ALTER TABLE `jiudianleixing` DISABLE KEYS */;
INSERT INTO `jiudianleixing` VALUES (71,'2024-02-05 13:53:27','酒店类型1'),(72,'2024-02-05 13:53:27','酒店类型2'),(73,'2024-02-05 13:53:27','酒店类型3'),(74,'2024-02-05 13:53:27','酒店类型4'),(75,'2024-02-05 13:53:27','酒店类型5'),(76,'2024-02-05 13:53:27','酒店类型6');
/*!40000 ALTER TABLE `jiudianleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudianxinxi`
--

DROP TABLE IF EXISTS `jiudianxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudianxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangjianmingcheng` varchar(200) NOT NULL COMMENT '房间名称',
  `jiudianleixing` varchar(200) DEFAULT NULL COMMENT '酒店类型',
  `fangjianleixing` varchar(200) NOT NULL COMMENT '房间类型',
  `fangjiantupian` longtext COMMENT '房间图片',
  `fangjiandizhi` varchar(200) DEFAULT NULL COMMENT '房间地址',
  `yiwanjiage` int(11) NOT NULL COMMENT '一晚价格',
  `fuwudianhua` varchar(200) DEFAULT NULL COMMENT '服务电话',
  `fangneisheshi` longtext COMMENT '房内设施',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `fangjianzhuangtai` varchar(200) DEFAULT NULL COMMENT '房间状态',
  `yunyingshangzhanghao` varchar(200) DEFAULT NULL COMMENT '运营商账号',
  `yunyingshangxingming` varchar(200) DEFAULT NULL COMMENT '运营商姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='酒店信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudianxinxi`
--

LOCK TABLES `jiudianxinxi` WRITE;
/*!40000 ALTER TABLE `jiudianxinxi` DISABLE KEYS */;
INSERT INTO `jiudianxinxi` VALUES (81,'2024-02-05 13:53:27','房间名称1','酒店类型1','单人间','file/jiudianxinxiFangjiantupian1.jpg,file/jiudianxinxiFangjiantupian2.jpg,file/jiudianxinxiFangjiantupian3.jpg','房间地址1',1,'010-21500991','房内设施1',1,'已预定','运营商账号1','运营商姓名1','是',''),(82,'2024-02-05 13:53:27','房间名称2','酒店类型2','单人间','file/jiudianxinxiFangjiantupian2.jpg,file/jiudianxinxiFangjiantupian3.jpg,file/jiudianxinxiFangjiantupian4.jpg','房间地址2',2,'010-21500992','房内设施2',2,'已预定','运营商账号2','运营商姓名2','是',''),(83,'2024-02-05 13:53:27','房间名称3','酒店类型3','单人间','file/jiudianxinxiFangjiantupian3.jpg,file/jiudianxinxiFangjiantupian4.jpg,file/jiudianxinxiFangjiantupian5.jpg','房间地址3',3,'010-21500993','房内设施3',3,'已预定','运营商账号3','运营商姓名3','是',''),(84,'2024-02-05 13:53:27','房间名称4','酒店类型4','单人间','file/jiudianxinxiFangjiantupian4.jpg,file/jiudianxinxiFangjiantupian5.jpg,file/jiudianxinxiFangjiantupian6.jpg','房间地址4',4,'010-21500994','房内设施4',4,'已预定','运营商账号4','运营商姓名4','是',''),(85,'2024-02-05 13:53:27','房间名称5','酒店类型5','单人间','file/jiudianxinxiFangjiantupian5.jpg,file/jiudianxinxiFangjiantupian6.jpg,file/jiudianxinxiFangjiantupian7.jpg','房间地址5',5,'010-21500995','房内设施5',5,'已预定','运营商账号5','运营商姓名5','是',''),(86,'2024-02-05 13:53:27','房间名称6','酒店类型6','单人间','file/jiudianxinxiFangjiantupian6.jpg,file/jiudianxinxiFangjiantupian7.jpg,file/jiudianxinxiFangjiantupian8.jpg','房间地址6',6,'010-21500996','房内设施6',6,'已预定','运营商账号6','运营商姓名6','是','');
/*!40000 ALTER TABLE `jiudianxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiudianyuding`
--

DROP TABLE IF EXISTS `jiudianyuding`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiudianyuding` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fangjianmingcheng` varchar(200) NOT NULL COMMENT '房间名称',
  `fangjianleixing` varchar(200) NOT NULL COMMENT '房间类型',
  `jiudianleixing` varchar(200) DEFAULT NULL COMMENT '酒店类型',
  `fangjiandizhi` varchar(200) DEFAULT NULL COMMENT '房间地址',
  `yiwanjiage` double NOT NULL COMMENT '一晚价格',
  `yudingtianshu` int(11) DEFAULT NULL COMMENT '预定天数',
  `zongjia` varchar(200) DEFAULT NULL COMMENT '总价',
  `fuwudianhua` varchar(200) DEFAULT NULL COMMENT '服务电话',
  `yudingshijian` datetime DEFAULT NULL COMMENT '预定时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `yunyingshangzhanghao` varchar(200) DEFAULT NULL COMMENT '运营商账号',
  `yunyingshangxingming` varchar(200) DEFAULT NULL COMMENT '运营商姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='酒店预定';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiudianyuding`
--

LOCK TABLES `jiudianyuding` WRITE;
/*!40000 ALTER TABLE `jiudianyuding` DISABLE KEYS */;
INSERT INTO `jiudianyuding` VALUES (91,'2024-02-05 13:53:27','房间名称1','房间类型1','酒店类型1','房间地址1',1,1,'总价1','010-21500991','2024-02-05 21:53:27','用户账号1','用户姓名1','未支付','是','','运营商账号1','运营商姓名1'),(92,'2024-02-05 13:53:27','房间名称2','房间类型2','酒店类型2','房间地址2',2,2,'总价2','010-21500992','2024-02-05 21:53:27','用户账号2','用户姓名2','未支付','是','','运营商账号2','运营商姓名2'),(93,'2024-02-05 13:53:27','房间名称3','房间类型3','酒店类型3','房间地址3',3,3,'总价3','010-21500993','2024-02-05 21:53:27','用户账号3','用户姓名3','未支付','是','','运营商账号3','运营商姓名3'),(94,'2024-02-05 13:53:27','房间名称4','房间类型4','酒店类型4','房间地址4',4,4,'总价4','010-21500994','2024-02-05 21:53:27','用户账号4','用户姓名4','未支付','是','','运营商账号4','运营商姓名4'),(95,'2024-02-05 13:53:27','房间名称5','房间类型5','酒店类型5','房间地址5',5,5,'总价5','010-21500995','2024-02-05 21:53:27','用户账号5','用户姓名5','未支付','是','','运营商账号5','运营商姓名5'),(96,'2024-02-05 13:53:27','房间名称6','房间类型6','酒店类型6','房间地址6',6,6,'总价6','010-21500996','2024-02-05 21:53:27','用户账号6','用户姓名6','未支付','是','','运营商账号6','运营商姓名6');
/*!40000 ALTER TABLE `jiudianyuding` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lvyougonglve`
--

DROP TABLE IF EXISTS `lvyougonglve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lvyougonglve` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gonglvemingcheng` varchar(200) DEFAULT NULL COMMENT '攻略名称',
  `gonglveleixing` varchar(200) DEFAULT NULL COMMENT '攻略类型',
  `tupian` longtext COMMENT '图片',
  `qidian` varchar(200) DEFAULT NULL COMMENT '起点',
  `tujingluduan` varchar(200) DEFAULT NULL COMMENT '途径路段',
  `mudedi` varchar(200) DEFAULT NULL COMMENT '目的地',
  `chuxingfangshi` varchar(200) DEFAULT NULL COMMENT '出行方式',
  `meishituijian` longtext COMMENT '美食推荐',
  `jingdiantuijian` longtext COMMENT '景点推荐',
  `jiudiantuijian` longtext COMMENT '酒店推荐',
  `gonglvexiangqing` longtext COMMENT '攻略详情',
  `youwantianshu` varchar(200) DEFAULT NULL COMMENT '游玩天数',
  `yujifeiyong` varchar(200) DEFAULT NULL COMMENT '预计费用',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='旅游攻略';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lvyougonglve`
--

LOCK TABLES `lvyougonglve` WRITE;
/*!40000 ALTER TABLE `lvyougonglve` DISABLE KEYS */;
INSERT INTO `lvyougonglve` VALUES (101,'2024-02-05 13:53:27','攻略名称1','攻略类型1','file/lvyougonglveTupian1.jpg,file/lvyougonglveTupian2.jpg,file/lvyougonglveTupian3.jpg','起点1','途径路段1','目的地1','出行方式1','美食推荐1','景点推荐1','酒店推荐1','攻略详情1','游玩天数1','预计费用1','用户账号1',1,'是',''),(102,'2024-02-05 13:53:27','攻略名称2','攻略类型2','file/lvyougonglveTupian2.jpg,file/lvyougonglveTupian3.jpg,file/lvyougonglveTupian4.jpg','起点2','途径路段2','目的地2','出行方式2','美食推荐2','景点推荐2','酒店推荐2','攻略详情2','游玩天数2','预计费用2','用户账号2',2,'是',''),(103,'2024-02-05 13:53:27','攻略名称3','攻略类型3','file/lvyougonglveTupian3.jpg,file/lvyougonglveTupian4.jpg,file/lvyougonglveTupian5.jpg','起点3','途径路段3','目的地3','出行方式3','美食推荐3','景点推荐3','酒店推荐3','攻略详情3','游玩天数3','预计费用3','用户账号3',3,'是',''),(104,'2024-02-05 13:53:27','攻略名称4','攻略类型4','file/lvyougonglveTupian4.jpg,file/lvyougonglveTupian5.jpg,file/lvyougonglveTupian6.jpg','起点4','途径路段4','目的地4','出行方式4','美食推荐4','景点推荐4','酒店推荐4','攻略详情4','游玩天数4','预计费用4','用户账号4',4,'是',''),(105,'2024-02-05 13:53:27','攻略名称5','攻略类型5','file/lvyougonglveTupian5.jpg,file/lvyougonglveTupian6.jpg,file/lvyougonglveTupian7.jpg','起点5','途径路段5','目的地5','出行方式5','美食推荐5','景点推荐5','酒店推荐5','攻略详情5','游玩天数5','预计费用5','用户账号5',5,'是',''),(106,'2024-02-05 13:53:27','攻略名称6','攻略类型6','file/lvyougonglveTupian6.jpg,file/lvyougonglveTupian7.jpg,file/lvyougonglveTupian8.jpg','起点6','途径路段6','目的地6','出行方式6','美食推荐6','景点推荐6','酒店推荐6','攻略详情6','游玩天数6','预计费用6','用户账号6',6,'是','');
/*!40000 ALTER TABLE `lvyougonglve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menpiaogoumai`
--

DROP TABLE IF EXISTS `menpiaogoumai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menpiaogoumai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) DEFAULT NULL COMMENT '订单编号',
  `jingdianmingcheng` varchar(200) DEFAULT NULL COMMENT '景点名称',
  `menpiaojiage` double DEFAULT NULL COMMENT '门票价格',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `dingdanjine` double DEFAULT NULL COMMENT '订单金额',
  `goumaishijian` datetime DEFAULT NULL COMMENT '购买时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  `yunyingshangzhanghao` varchar(200) DEFAULT NULL COMMENT '运营商账号',
  `yunyingshangxingming` varchar(200) DEFAULT NULL COMMENT '运营商姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dingdanbianhao` (`dingdanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='门票购买';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menpiaogoumai`
--

LOCK TABLES `menpiaogoumai` WRITE;
/*!40000 ALTER TABLE `menpiaogoumai` DISABLE KEYS */;
INSERT INTO `menpiaogoumai` VALUES (131,'2024-02-05 13:53:27','1111111111','景点名称1',1,1,1,'2024-02-05 21:53:27','用户账号1','用户姓名1','手机号码1','未支付','运营商账号1','运营商姓名1'),(132,'2024-02-05 13:53:27','2222222222','景点名称2',2,2,2,'2024-02-05 21:53:27','用户账号2','用户姓名2','手机号码2','未支付','运营商账号2','运营商姓名2'),(133,'2024-02-05 13:53:27','3333333333','景点名称3',3,3,3,'2024-02-05 21:53:27','用户账号3','用户姓名3','手机号码3','未支付','运营商账号3','运营商姓名3'),(134,'2024-02-05 13:53:27','4444444444','景点名称4',4,4,4,'2024-02-05 21:53:27','用户账号4','用户姓名4','手机号码4','未支付','运营商账号4','运营商姓名4'),(135,'2024-02-05 13:53:27','5555555555','景点名称5',5,5,5,'2024-02-05 21:53:27','用户账号5','用户姓名5','手机号码5','未支付','运营商账号5','运营商姓名5'),(136,'2024-02-05 13:53:27','6666666666','景点名称6',6,6,6,'2024-02-05 21:53:27','用户账号6','用户姓名6','手机号码6','未支付','运营商账号6','运营商姓名6');
/*!40000 ALTER TABLE `menpiaogoumai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-02-05 13:53:27','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"攻略类型\",\"menuJump\":\"列表\",\"tableName\":\"gonglveleixing\"},{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"旅游攻略\",\"menuJump\":\"列表\",\"tableName\":\"lvyougonglve\"}],\"fontClass\":\"icon-common30\",\"menu\":\"旅游路线管理\",\"unicode\":\"&#xee30;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"酒店预定\",\"menuJump\":\"列表\",\"tableName\":\"jiudianyuding\"},{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"酒店类型\",\"menuJump\":\"列表\",\"tableName\":\"jiudianleixing\"},{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\",\"审核\"],\"menu\":\"酒店信息\",\"menuJump\":\"列表\",\"tableName\":\"jiudianxinxi\"}],\"fontClass\":\"icon-common31\",\"menu\":\"酒店信息管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"门票购买\",\"menuJump\":\"列表\",\"tableName\":\"menpiaogoumai\"},{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"景点类型\",\"menuJump\":\"列表\",\"tableName\":\"jingdianleixing\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"}],\"fontClass\":\"icon-common4\",\"menu\":\"景点信息管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common26\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"运营商\",\"menuJump\":\"列表\",\"tableName\":\"yunyingshang\"}],\"fontClass\":\"icon-user7\",\"menu\":\"运营商管理\",\"unicode\":\"&#xef9d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user7\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9d;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"购买\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"}],\"menu\":\"景点信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"预定\"],\"menu\":\"酒店信息\",\"menuJump\":\"列表\",\"tableName\":\"jiudianxinxi\"}],\"menu\":\"酒店信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"旅游攻略\",\"menuJump\":\"列表\",\"tableName\":\"lvyougonglve\"}],\"menu\":\"旅游路线管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"旅游攻略\",\"menuJump\":\"列表\",\"tableName\":\"lvyougonglve\"}],\"fontClass\":\"icon-common30\",\"menu\":\"旅游路线管理\",\"unicode\":\"&#xee30;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common39\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xeeba;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"门票购买\",\"menuJump\":\"列表\",\"tableName\":\"menpiaogoumai\"}],\"fontClass\":\"icon-common4\",\"menu\":\"景点信息管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"支付\"],\"menu\":\"酒店预定\",\"menuJump\":\"列表\",\"tableName\":\"jiudianyuding\"}],\"fontClass\":\"icon-common31\",\"menu\":\"酒店信息管理\",\"unicode\":\"&#xee48;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"购买\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"}],\"menu\":\"景点信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"预定\"],\"menu\":\"酒店信息\",\"menuJump\":\"列表\",\"tableName\":\"jiudianxinxi\"}],\"menu\":\"酒店信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"旅游攻略\",\"menuJump\":\"列表\",\"tableName\":\"lvyougonglve\"}],\"menu\":\"旅游路线管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"酒店类型\",\"menuJump\":\"列表\",\"tableName\":\"jiudianleixing\"},{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"酒店信息\",\"menuJump\":\"列表\",\"tableName\":\"jiudianxinxi\"},{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"酒店预定\",\"menuJump\":\"列表\",\"tableName\":\"jiudianyuding\"}],\"fontClass\":\"icon-common31\",\"menu\":\"酒店信息管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"景点类型\",\"menuJump\":\"列表\",\"tableName\":\"jingdianleixing\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"},{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"门票购买\",\"menuJump\":\"列表\",\"tableName\":\"menpiaogoumai\"}],\"fontClass\":\"icon-common4\",\"menu\":\"景点信息管理\",\"unicode\":\"&#xedab;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"购买\"],\"menu\":\"景点信息\",\"menuJump\":\"列表\",\"tableName\":\"jingdianxinxi\"}],\"menu\":\"景点信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"预定\"],\"menu\":\"酒店信息\",\"menuJump\":\"列表\",\"tableName\":\"jiudianxinxi\"}],\"menu\":\"酒店信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"旅游攻略\",\"menuJump\":\"列表\",\"tableName\":\"lvyougonglve\"}],\"menu\":\"旅游路线管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"运营商\",\"tableName\":\"yunyingshang\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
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
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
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
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-02-05 13:53:27','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-02-05 13:53:27','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-02-05 13:53:27','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-02-05 13:53:27','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-02-05 13:53:27','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-02-05 13:53:27','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-02-05 13:53:27','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yunyingshang`
--

DROP TABLE IF EXISTS `yunyingshang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yunyingshang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yunyingshangzhanghao` varchar(200) NOT NULL COMMENT '运营商账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `yunyingshangxingming` varchar(200) NOT NULL COMMENT '运营商姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yunyingshangzhanghao` (`yunyingshangzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='运营商';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yunyingshang`
--

LOCK TABLES `yunyingshang` WRITE;
/*!40000 ALTER TABLE `yunyingshang` DISABLE KEYS */;
INSERT INTO `yunyingshang` VALUES (121,'2024-02-05 13:53:27','运营商账号1','123456','运营商姓名1','file/yunyingshangTouxiang1.jpg','男','19819881111','是',''),(122,'2024-02-05 13:53:27','运营商账号2','123456','运营商姓名2','file/yunyingshangTouxiang2.jpg','男','19819881112','是',''),(123,'2024-02-05 13:53:27','运营商账号3','123456','运营商姓名3','file/yunyingshangTouxiang3.jpg','男','19819881113','是',''),(124,'2024-02-05 13:53:27','运营商账号4','123456','运营商姓名4','file/yunyingshangTouxiang4.jpg','男','19819881114','是',''),(125,'2024-02-05 13:53:27','运营商账号5','123456','运营商姓名5','file/yunyingshangTouxiang5.jpg','男','19819881115','是',''),(126,'2024-02-05 13:53:27','运营商账号6','123456','运营商姓名6','file/yunyingshangTouxiang6.jpg','男','19819881116','是','');
/*!40000 ALTER TABLE `yunyingshang` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-02-09 14:35:33
