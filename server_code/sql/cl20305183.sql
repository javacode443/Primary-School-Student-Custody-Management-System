-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl20305183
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
-- Current Database: `cl20305183`
--

/*!40000 DROP DATABASE IF EXISTS `cl20305183`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl20305183` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl20305183`;

--
-- Table structure for table `banjixinxi`
--

DROP TABLE IF EXISTS `banjixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `banjixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  `renshu` int(11) DEFAULT NULL COMMENT '人数',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '班主任',
  `banjixiangqing` longtext COMMENT '班级详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231166722 DEFAULT CHARSET=utf8 COMMENT='班级信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banjixinxi`
--

LOCK TABLES `banjixinxi` WRITE;
/*!40000 ALTER TABLE `banjixinxi` DISABLE KEYS */;
INSERT INTO `banjixinxi` VALUES (61,'2024-03-12 08:08:36','班级1',1,'班主任1','班级详情1'),(62,'2024-03-12 08:08:36','班级2',2,'班主任2','班级详情2'),(63,'2024-03-12 08:08:36','班级3',3,'班主任3','班级详情3'),(64,'2024-03-12 08:08:36','班级4',4,'班主任4','班级详情4'),(65,'2024-03-12 08:08:36','班级5',5,'班主任5','班级详情5'),(66,'2024-03-12 08:08:36','班级6',6,'班主任6','班级详情6'),(1710231166721,'2024-03-12 08:12:45','301',36,'张三','i还是裁剪啊审批局擦拭破击擦');
/*!40000 ALTER TABLE `banjixinxi` ENABLE KEYS */;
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
-- Table structure for table `fankuijilu`
--

DROP TABLE IF EXISTS `fankuijilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fankuijilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `fankuibianhao` varchar(200) DEFAULT NULL COMMENT '反馈编号',
  `jiazhangzhanghao` varchar(200) DEFAULT NULL COMMENT '家长账号',
  `jiazhangxingming` varchar(200) DEFAULT NULL COMMENT '家长姓名',
  `fankuixiangqing` longtext COMMENT '反馈详情',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  PRIMARY KEY (`id`),
  UNIQUE KEY `fankuibianhao` (`fankuibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231580993 DEFAULT CHARSET=utf8 COMMENT='反馈记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fankuijilu`
--

LOCK TABLES `fankuijilu` WRITE;
/*!40000 ALTER TABLE `fankuijilu` DISABLE KEYS */;
INSERT INTO `fankuijilu` VALUES (111,'2024-03-12 08:08:37','1111111111','家长账号1','家长姓名1','反馈详情1','教师工号1','教师姓名1'),(112,'2024-03-12 08:08:37','2222222222','家长账号2','家长姓名2','反馈详情2','教师工号2','教师姓名2'),(113,'2024-03-12 08:08:37','3333333333','家长账号3','家长姓名3','反馈详情3','教师工号3','教师姓名3'),(114,'2024-03-12 08:08:37','4444444444','家长账号4','家长姓名4','反馈详情4','教师工号4','教师姓名4'),(115,'2024-03-12 08:08:37','5555555555','家长账号5','家长姓名5','反馈详情5','教师工号5','教师姓名5'),(116,'2024-03-12 08:08:37','6666666666','家长账号6','家长姓名6','反馈详情6','教师工号6','教师姓名6'),(1710231580992,'2024-03-12 08:19:40','1710231571161','家长1','王五','学校的卫生环境太差劲','教师1','张三');
/*!40000 ALTER TABLE `fankuijilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `tupian` longtext COMMENT '图片',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `shenfenzhenghao` varchar(200) DEFAULT NULL COMMENT '身份证号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231110103 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (51,'2024-03-12 08:08:36','教师工号1','123456','教师姓名1','男','file/jiaoshiTupian1.jpg','19819881111','441622200101010001'),(52,'2024-03-12 08:08:36','教师工号2','123456','教师姓名2','男','file/jiaoshiTupian2.jpg','19819881112','441622200202020002'),(53,'2024-03-12 08:08:36','教师工号3','123456','教师姓名3','男','file/jiaoshiTupian3.jpg','19819881113','441622200303030003'),(54,'2024-03-12 08:08:36','教师工号4','123456','教师姓名4','男','file/jiaoshiTupian4.jpg','19819881114','441622200404040004'),(55,'2024-03-12 08:08:36','教师工号5','123456','教师姓名5','男','file/jiaoshiTupian5.jpg','19819881115','441622200505050005'),(56,'2024-03-12 08:08:36','教师工号6','123456','教师姓名6','男','file/jiaoshiTupian6.jpg','19819881116','441622200606060006'),(1710231110102,'2024-03-12 08:11:50','教师1','123456','张三','男','file/1710231099001.jpeg','13548235685','441254863524856356');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshipingjia`
--

DROP TABLE IF EXISTS `jiaoshipingjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshipingjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `pingjiadengji` varchar(200) DEFAULT NULL COMMENT '评价等级',
  `pingjiaxiangqing` longtext COMMENT '评价详情',
  `jiazhangzhanghao` varchar(200) DEFAULT NULL COMMENT '家长账号',
  `jiazhangxingming` varchar(200) DEFAULT NULL COMMENT '家长姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231610314 DEFAULT CHARSET=utf8 COMMENT='教师评价';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshipingjia`
--

LOCK TABLES `jiaoshipingjia` WRITE;
/*!40000 ALTER TABLE `jiaoshipingjia` DISABLE KEYS */;
INSERT INTO `jiaoshipingjia` VALUES (131,'2024-03-12 08:08:37','班级1','教师工号1','教师姓名1','优秀','评价详情1','家长账号1','家长姓名1'),(132,'2024-03-12 08:08:37','班级2','教师工号2','教师姓名2','优秀','评价详情2','家长账号2','家长姓名2'),(133,'2024-03-12 08:08:37','班级3','教师工号3','教师姓名3','优秀','评价详情3','家长账号3','家长姓名3'),(134,'2024-03-12 08:08:37','班级4','教师工号4','教师姓名4','优秀','评价详情4','家长账号4','家长姓名4'),(135,'2024-03-12 08:08:37','班级5','教师工号5','教师姓名5','优秀','评价详情5','家长账号5','家长姓名5'),(136,'2024-03-12 08:08:37','班级6','教师工号6','教师姓名6','优秀','评价详情6','家长账号6','家长姓名6'),(1710231610313,'2024-03-12 08:20:09','301','教师1','张三','优秀','教师优秀','家长1','王五');
/*!40000 ALTER TABLE `jiaoshipingjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiazhang`
--

DROP TABLE IF EXISTS `jiazhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiazhang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiazhangzhanghao` varchar(200) NOT NULL COMMENT '家长账号',
  `jiazhangxingming` varchar(200) NOT NULL COMMENT '家长姓名',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiazhangzhanghao` (`jiazhangzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231380282 DEFAULT CHARSET=utf8 COMMENT='家长';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiazhang`
--

LOCK TABLES `jiazhang` WRITE;
/*!40000 ALTER TABLE `jiazhang` DISABLE KEYS */;
INSERT INTO `jiazhang` VALUES (41,'2024-03-12 08:08:36','家长账号1','家长姓名1','123456','file/jiazhangTouxiang1.jpg','男','19819881111'),(42,'2024-03-12 08:08:36','家长账号2','家长姓名2','123456','file/jiazhangTouxiang2.jpg','男','19819881112'),(43,'2024-03-12 08:08:36','家长账号3','家长姓名3','123456','file/jiazhangTouxiang3.jpg','男','19819881113'),(44,'2024-03-12 08:08:36','家长账号4','家长姓名4','123456','file/jiazhangTouxiang4.jpg','男','19819881114'),(45,'2024-03-12 08:08:36','家长账号5','家长姓名5','123456','file/jiazhangTouxiang5.jpg','男','19819881115'),(46,'2024-03-12 08:08:36','家长账号6','家长姓名6','123456','file/jiazhangTouxiang6.jpg','男','19819881116'),(1710231380281,'2024-03-12 08:16:20','家长1','王五','123456','file/1710231373911.jpeg','女','13548235685');
/*!40000 ALTER TABLE `jiazhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meiricaipu`
--

DROP TABLE IF EXISTS `meiricaipu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meiricaipu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `tupian` longtext COMMENT '图片',
  `yongcanshijian` varchar(200) DEFAULT NULL COMMENT '用餐时间',
  `caipuxiangqing` longtext COMMENT '菜谱详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231214479 DEFAULT CHARSET=utf8 COMMENT='每日菜谱';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meiricaipu`
--

LOCK TABLES `meiricaipu` WRITE;
/*!40000 ALTER TABLE `meiricaipu` DISABLE KEYS */;
INSERT INTO `meiricaipu` VALUES (91,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian1.jpg,file/meiricaipuTupian2.jpg,file/meiricaipuTupian3.jpg','早餐','菜谱详情1'),(92,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian2.jpg,file/meiricaipuTupian3.jpg,file/meiricaipuTupian4.jpg','早餐','菜谱详情2'),(93,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian3.jpg,file/meiricaipuTupian4.jpg,file/meiricaipuTupian5.jpg','早餐','菜谱详情3'),(94,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian4.jpg,file/meiricaipuTupian5.jpg,file/meiricaipuTupian6.jpg','早餐','菜谱详情4'),(95,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian5.jpg,file/meiricaipuTupian6.jpg,file/meiricaipuTupian7.jpg','早餐','菜谱详情5'),(96,'2024-03-12 08:08:36','2024-03-12','file/meiricaipuTupian6.jpg,file/meiricaipuTupian7.jpg,file/meiricaipuTupian8.jpg','早餐','菜谱详情6'),(1710231214478,'2024-03-12 08:13:33','2024-03-12','file/1710231208065.jpg','中餐','啊哈搜赔偿金阿是破局破啊数据破啊单据阿婆说大V');
/*!40000 ALTER TABLE `meiricaipu` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-03-12 08:08:37','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"家长\",\"menuJump\":\"列表\",\"tableName\":\"jiazhang\"},{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user7\",\"menu\":\"用户信息管理\",\"unicode\":\"&#xef9d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"班级信息\",\"menuJump\":\"列表\",\"tableName\":\"banjixinxi\"}],\"fontClass\":\"icon-common11\",\"menu\":\"班级信息管理\",\"unicode\":\"&#xeded;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"通知类型\",\"menuJump\":\"列表\",\"tableName\":\"tongzhileixing\"},{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"通知信息\",\"menuJump\":\"列表\",\"tableName\":\"tongzhixinxi\"}],\"fontClass\":\"icon-common20\",\"menu\":\"通知信息管理\",\"unicode\":\"&#xee02;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"每日菜谱\",\"menuJump\":\"列表\",\"tableName\":\"meiricaipu\"}],\"fontClass\":\"icon-common33\",\"menu\":\"每日菜谱管理\",\"unicode\":\"&#xee6a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"作业信息\",\"menuJump\":\"列表\",\"tableName\":\"zuoyexinxi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"作业信息管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"反馈记录\",\"menuJump\":\"列表\",\"tableName\":\"fankuijilu\"}],\"fontClass\":\"icon-common31\",\"menu\":\"反馈记录管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生考勤\",\"menuJump\":\"列表\",\"tableName\":\"xueshengkaoqin\"}],\"fontClass\":\"icon-common3\",\"menu\":\"学生考勤管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"教师评价\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshipingjia\"}],\"fontClass\":\"icon-common27\",\"menu\":\"教师评价管理\",\"unicode\":\"&#xee2c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common12\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xedf4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"menuJump\":\"列表\",\"tableName\":\"tongzhixinxi\",\"unicode\":\"&#xef24;\"}],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"menuJump\":\"列表\",\"tableName\":\"meiricaipu\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"查看\"],\"menu\":\"作业信息\",\"menuJump\":\"列表\",\"tableName\":\"zuoyexinxi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"作业信息管理\",\"unicode\":\"&#xedd1;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"menuJump\":\"列表\",\"tableName\":\"tongzhixinxi\",\"unicode\":\"&#xef24;\"}],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"menuJump\":\"列表\",\"tableName\":\"meiricaipu\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"反馈记录\",\"menuJump\":\"列表\",\"tableName\":\"fankuijilu\"}],\"fontClass\":\"icon-common31\",\"menu\":\"反馈记录管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"查看\"],\"menu\":\"学生考勤\",\"menuJump\":\"列表\",\"tableName\":\"xueshengkaoqin\"}],\"fontClass\":\"icon-common3\",\"menu\":\"学生考勤管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师评价\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshipingjia\"}],\"fontClass\":\"icon-common27\",\"menu\":\"教师评价管理\",\"unicode\":\"&#xee2c;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"menuJump\":\"列表\",\"tableName\":\"tongzhixinxi\",\"unicode\":\"&#xef24;\"}],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"menuJump\":\"列表\",\"tableName\":\"meiricaipu\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"家长\",\"tableName\":\"jiazhang\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"家长\",\"menuJump\":\"列表\",\"tableName\":\"jiazhang\"}],\"fontClass\":\"icon-user7\",\"menu\":\"用户信息管理\",\"unicode\":\"&#xef9d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-paint\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"作业信息\",\"menuJump\":\"列表\",\"tableName\":\"zuoyexinxi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"作业信息管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"反馈记录\",\"menuJump\":\"列表\",\"tableName\":\"fankuijilu\"}],\"fontClass\":\"icon-common31\",\"menu\":\"反馈记录管理\",\"unicode\":\"&#xee48;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pay\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生考勤\",\"menuJump\":\"列表\",\"tableName\":\"xueshengkaoqin\"}],\"fontClass\":\"icon-common3\",\"menu\":\"学生考勤管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"menu\":\"教师评价\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshipingjia\"}],\"fontClass\":\"icon-common27\",\"menu\":\"教师评价管理\",\"unicode\":\"&#xee2c;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"menuJump\":\"列表\",\"tableName\":\"tongzhixinxi\",\"unicode\":\"&#xef24;\"}],\"fontClass\":\"icon-common42\",\"menu\":\"通知信息\",\"unicode\":\"&#xef24;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"menuJump\":\"列表\",\"tableName\":\"meiricaipu\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"每日菜谱\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','dor4ox51cqe4f48ts925tzzlylir5n2g','2024-03-12 08:12:06','2024-03-12 09:12:24'),(2,1710231110102,'教师1','jiaoshi','教师','8awxp5ofa26cooqm4t6ty09xyodprmad','2024-03-12 08:14:14','2024-03-12 09:14:14'),(3,1710231348817,'学生1','xuesheng','学生','v3sglj0loopwdik0ub7x368a1mcb4v9n','2024-03-12 08:18:39','2024-03-12 09:18:40'),(4,1710231380281,'家长1','jiazhang','家长','imwbfrmbdgvjitk1oznup0ho1csv9ijp','2024-03-12 08:19:11','2024-03-12 09:19:11');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tongzhileixing`
--

DROP TABLE IF EXISTS `tongzhileixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tongzhileixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tongzhileixing` varchar(200) DEFAULT NULL COMMENT '通知类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231175773 DEFAULT CHARSET=utf8 COMMENT='通知类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tongzhileixing`
--

LOCK TABLES `tongzhileixing` WRITE;
/*!40000 ALTER TABLE `tongzhileixing` DISABLE KEYS */;
INSERT INTO `tongzhileixing` VALUES (71,'2024-03-12 08:08:36','通知类型1'),(72,'2024-03-12 08:08:36','通知类型2'),(73,'2024-03-12 08:08:36','通知类型3'),(74,'2024-03-12 08:08:36','通知类型4'),(75,'2024-03-12 08:08:36','通知类型5'),(76,'2024-03-12 08:08:36','通知类型6'),(1710231175772,'2024-03-12 08:12:54','公告');
/*!40000 ALTER TABLE `tongzhileixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tongzhixinxi`
--

DROP TABLE IF EXISTS `tongzhixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tongzhixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tongzhibiaoti` varchar(200) DEFAULT NULL COMMENT '通知标题',
  `tongzhileixing` varchar(200) DEFAULT NULL COMMENT '通知类型',
  `fengmian` longtext COMMENT '封面',
  `tongzhixiangqing` longtext COMMENT '通知详情',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231193538 DEFAULT CHARSET=utf8 COMMENT='通知信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tongzhixinxi`
--

LOCK TABLES `tongzhixinxi` WRITE;
/*!40000 ALTER TABLE `tongzhixinxi` DISABLE KEYS */;
INSERT INTO `tongzhixinxi` VALUES (81,'2024-03-12 08:08:36','通知标题1','通知类型1','file/tongzhixinxiFengmian1.jpg,file/tongzhixinxiFengmian2.jpg,file/tongzhixinxiFengmian3.jpg','通知详情1','2024-03-12 16:08:36'),(82,'2024-03-12 08:08:36','通知标题2','通知类型2','file/tongzhixinxiFengmian2.jpg,file/tongzhixinxiFengmian3.jpg,file/tongzhixinxiFengmian4.jpg','通知详情2','2024-03-12 16:08:36'),(83,'2024-03-12 08:08:36','通知标题3','通知类型3','file/tongzhixinxiFengmian3.jpg,file/tongzhixinxiFengmian4.jpg,file/tongzhixinxiFengmian5.jpg','通知详情3','2024-03-12 16:08:36'),(84,'2024-03-12 08:08:36','通知标题4','通知类型4','file/tongzhixinxiFengmian4.jpg,file/tongzhixinxiFengmian5.jpg,file/tongzhixinxiFengmian6.jpg','通知详情4','2024-03-12 16:08:36'),(85,'2024-03-12 08:08:36','通知标题5','通知类型5','file/tongzhixinxiFengmian5.jpg,file/tongzhixinxiFengmian6.jpg,file/tongzhixinxiFengmian7.jpg','通知详情5','2024-03-12 16:08:36'),(86,'2024-03-12 08:08:36','通知标题6','通知类型6','file/tongzhixinxiFengmian6.jpg,file/tongzhixinxiFengmian7.jpg,file/tongzhixinxiFengmian8.jpg','通知详情6','2024-03-12 16:08:36'),(1710231193537,'2024-03-12 08:13:12','公告','公告','file/1710231188320.jpeg','死哦啊哈成佛爬山坡v久啊都怕搜惧怕的搜集','2024-03-12 16:13:09');
/*!40000 ALTER TABLE `tongzhixinxi` ENABLE KEYS */;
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
INSERT INTO `users` VALUES (1,'2024-03-12 08:08:37','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `mima` varchar(200) DEFAULT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  `shenfenzhenghaoma` varchar(200) DEFAULT NULL COMMENT '身份证号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231348818 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (31,'2024-03-12 08:08:36','学号1','123456','学生姓名1','file/xueshengTouxiang1.jpg','男','班级1','441622200101010001'),(32,'2024-03-12 08:08:36','学号2','123456','学生姓名2','file/xueshengTouxiang2.jpg','男','班级2','441622200202020002'),(33,'2024-03-12 08:08:36','学号3','123456','学生姓名3','file/xueshengTouxiang3.jpg','男','班级3','441622200303030003'),(34,'2024-03-12 08:08:36','学号4','123456','学生姓名4','file/xueshengTouxiang4.jpg','男','班级4','441622200404040004'),(35,'2024-03-12 08:08:36','学号5','123456','学生姓名5','file/xueshengTouxiang5.jpg','男','班级5','441622200505050005'),(36,'2024-03-12 08:08:36','学号6','123456','学生姓名6','file/xueshengTouxiang6.jpg','男','班级6','441622200606060006'),(1710231348817,'2024-03-12 08:15:48','学生1','123456','李斯','file/1710231337021.jpg','女','301','110245863584523562');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xueshengkaoqin`
--

DROP TABLE IF EXISTS `xueshengkaoqin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xueshengkaoqin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  `jiazhangzhanghao` varchar(200) DEFAULT NULL COMMENT '家长账号',
  `jiazhangxingming` varchar(200) DEFAULT NULL COMMENT '家长姓名',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `kaoqinzhuangtai` varchar(200) DEFAULT NULL COMMENT '考勤状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231465707 DEFAULT CHARSET=utf8 COMMENT='学生考勤';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xueshengkaoqin`
--

LOCK TABLES `xueshengkaoqin` WRITE;
/*!40000 ALTER TABLE `xueshengkaoqin` DISABLE KEYS */;
INSERT INTO `xueshengkaoqin` VALUES (121,'2024-03-12 08:08:37','学号1','学生姓名1','性别1','班级1','家长账号1','家长姓名1','2024-03-12','正常'),(122,'2024-03-12 08:08:37','学号2','学生姓名2','性别2','班级2','家长账号2','家长姓名2','2024-03-12','正常'),(123,'2024-03-12 08:08:37','学号3','学生姓名3','性别3','班级3','家长账号3','家长姓名3','2024-03-12','正常'),(124,'2024-03-12 08:08:37','学号4','学生姓名4','性别4','班级4','家长账号4','家长姓名4','2024-03-12','正常'),(125,'2024-03-12 08:08:37','学号5','学生姓名5','性别5','班级5','家长账号5','家长姓名5','2024-03-12','正常'),(126,'2024-03-12 08:08:37','学号6','学生姓名6','性别6','班级6','家长账号6','家长姓名6','2024-03-12','正常'),(1710231465706,'2024-03-12 08:17:45','学生1','李斯','女','301','家长1','王五','2024-03-19','正常');
/*!40000 ALTER TABLE `xueshengkaoqin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zuoyexinxi`
--

DROP TABLE IF EXISTS `zuoyexinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zuoyexinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `riqi` date DEFAULT NULL COMMENT '日期',
  `zuoyeneirong` longtext COMMENT '作业内容',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1710231448869 DEFAULT CHARSET=utf8 COMMENT='作业信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zuoyexinxi`
--

LOCK TABLES `zuoyexinxi` WRITE;
/*!40000 ALTER TABLE `zuoyexinxi` DISABLE KEYS */;
INSERT INTO `zuoyexinxi` VALUES (101,'2024-03-12 08:08:37','2024-03-12','作业内容1','教师工号1','教师姓名1','学号1','学生姓名1','班级1'),(102,'2024-03-12 08:08:37','2024-03-12','作业内容2','教师工号2','教师姓名2','学号2','学生姓名2','班级2'),(103,'2024-03-12 08:08:37','2024-03-12','作业内容3','教师工号3','教师姓名3','学号3','学生姓名3','班级3'),(104,'2024-03-12 08:08:37','2024-03-12','作业内容4','教师工号4','教师姓名4','学号4','学生姓名4','班级4'),(105,'2024-03-12 08:08:37','2024-03-12','作业内容5','教师工号5','教师姓名5','学号5','学生姓名5','班级5'),(106,'2024-03-12 08:08:37','2024-03-12','作业内容6','教师工号6','教师姓名6','学号6','学生姓名6','班级6'),(1710231448868,'2024-03-12 08:17:28','2024-03-12','练习册三本','教师1','张三','学生1','李斯','301');
/*!40000 ALTER TABLE `zuoyexinxi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-12 16:57:26
