-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl1623658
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
-- Current Database: `cl1623658`
--

/*!40000 DROP DATABASE IF EXISTS `cl1623658`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl1623658` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl1623658`;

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
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/1706973285623.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusstushuxinxi`
--

DROP TABLE IF EXISTS `discusstushuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusstushuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973362586 DEFAULT CHARSET=utf8 COMMENT='图书信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusstushuxinxi`
--

LOCK TABLES `discusstushuxinxi` WRITE;
/*!40000 ALTER TABLE `discusstushuxinxi` DISABLE KEYS */;
INSERT INTO `discusstushuxinxi` VALUES (1706973362585,'2024-02-03 15:16:01',1706973260207,1706973154061,'file/1706973148536.jpg','1','可以评价',NULL);
/*!40000 ALTER TABLE `discusstushuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `duzhe`
--

DROP TABLE IF EXISTS `duzhe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `duzhe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `duzhezhanghao` varchar(200) NOT NULL COMMENT '读者账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `duzhexingming` varchar(200) NOT NULL COMMENT '读者姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `duzhezhanghao` (`duzhezhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973154062 DEFAULT CHARSET=utf8 COMMENT='读者';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `duzhe`
--

LOCK TABLES `duzhe` WRITE;
/*!40000 ALTER TABLE `duzhe` DISABLE KEYS */;
INSERT INTO `duzhe` VALUES (31,'2024-02-03 15:09:05','读者账号1','123456','读者姓名1','file/duzheTouxiang1.jpg','男','19819881111'),(32,'2024-02-03 15:09:05','读者账号2','123456','读者姓名2','file/duzheTouxiang2.jpg','男','19819881112'),(33,'2024-02-03 15:09:05','读者账号3','123456','读者姓名3','file/duzheTouxiang3.jpg','男','19819881113'),(34,'2024-02-03 15:09:05','读者账号4','123456','读者姓名4','file/duzheTouxiang4.jpg','男','19819881114'),(35,'2024-02-03 15:09:05','读者账号5','123456','读者姓名5','file/duzheTouxiang5.jpg','男','19819881115'),(36,'2024-02-03 15:09:05','读者账号6','123456','读者姓名6','file/duzheTouxiang6.jpg','男','19819881116'),(1706973154061,'2024-02-03 15:12:34','1','1','1','file/1706973148536.jpg','女','13612312312');
/*!40000 ALTER TABLE `duzhe` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-02-03 15:09:05','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"图书管理员\",\"menuJump\":\"列表\",\"tableName\":\"tushuguanliyuan\"}],\"fontClass\":\"icon-user2\",\"menu\":\"管理者管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"图书信息\",\"menuJump\":\"列表\",\"tableName\":\"tushuxinxi\"},{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"图书借阅\",\"menuJump\":\"列表\",\"tableName\":\"tushujieyue\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"图书归还\",\"menuJump\":\"列表\",\"tableName\":\"tushuguihai\"}],\"fontClass\":\"icon-common47\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common44\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"图书资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common5\",\"menu\":\"图书资讯管理\",\"unicode\":\"&#xedae;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"读者\",\"menuJump\":\"列表\",\"tableName\":\"duzhe\"}],\"fontClass\":\"icon-user6\",\"menu\":\"读者管理\",\"unicode\":\"&#xef9c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"图书分类\",\"menuJump\":\"列表\",\"tableName\":\"tushufenlei\"}],\"fontClass\":\"icon-common33\",\"menu\":\"图书分类管理\",\"unicode\":\"&#xee6a;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\",\"图书借阅\"],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息\",\"menuJump\":\"列表\",\"tableName\":\"tushuxinxi\",\"unicode\":\"&#xee00;\"}],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯管理\",\"unicode\":\"&#xedfb;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common23\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xee05;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"删除\",\"归还\",\"修改\"],\"menu\":\"图书借阅\",\"menuJump\":\"列表\",\"tableName\":\"tushujieyue\"},{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"图书归还\",\"menuJump\":\"列表\",\"tableName\":\"tushuguihai\"}],\"fontClass\":\"icon-common47\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xef63;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\",\"图书借阅\"],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息\",\"menuJump\":\"列表\",\"tableName\":\"tushuxinxi\",\"unicode\":\"&#xee00;\"}],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯管理\",\"unicode\":\"&#xedfb;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"读者\",\"tableName\":\"duzhe\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"图书归还\",\"menuJump\":\"列表\",\"tableName\":\"tushuguihai\"},{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"图书信息\",\"menuJump\":\"列表\",\"tableName\":\"tushuxinxi\"},{\"appFrontIcon\":\"cuIcon-skin\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"图书借阅\",\"menuJump\":\"列表\",\"tableName\":\"tushujieyue\"}],\"fontClass\":\"icon-common47\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"图书分类\",\"menuJump\":\"列表\",\"tableName\":\"tushufenlei\"}],\"fontClass\":\"icon-common33\",\"menu\":\"图书分类管理\",\"unicode\":\"&#xee6a;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\",\"图书借阅\"],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息\",\"menuJump\":\"列表\",\"tableName\":\"tushuxinxi\",\"unicode\":\"&#xee00;\"}],\"fontClass\":\"icon-common19\",\"menu\":\"图书信息管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xedfb;\"}],\"fontClass\":\"icon-common14\",\"menu\":\"图书资讯管理\",\"unicode\":\"&#xedfb;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"图书管理员\",\"tableName\":\"tushuguanliyuan\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973303441 DEFAULT CHARSET=utf8 COMMENT='图书资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (101,'2024-02-03 15:09:05','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(102,'2024-02-03 15:09:05','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(103,'2024-02-03 15:09:05','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(104,'2024-02-03 15:09:05','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(105,'2024-02-03 15:09:05','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(106,'2024-02-03 15:09:05','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。'),(1706973303440,'2024-02-03 15:15:02','新书','简述','file/1706973296879.jpg','<p>详情</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=1706973337146 DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1706973334821,'2024-02-03 15:15:34',1706973260207,'tushuxinxi','1706973212884','file/1706973227678.jpg','1','小说类',NULL,1706973154061),(1706973337145,'2024-02-03 15:15:36',1706973260207,'tushuxinxi','1706973212884','file/1706973227678.jpg','21',NULL,NULL,1706973154061);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1706973154061,'1','duzhe','读者','wwm6a3c16uqmu1ysdtcr51st489adl1h','2024-02-03 15:12:38','2024-02-03 16:15:18'),(2,1706973186266,'2','tushuguanliyuan','管理员','64fmjink9xj5ps50gfyyaxoss2t8zvd1','2024-02-03 15:13:12','2024-02-03 16:16:24'),(3,1,'admin','users','管理员','lrixsb5dvg6oxu9wfosf1p2xjhe19k6b','2024-02-03 15:14:32','2024-02-03 16:17:15');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tushufenlei`
--

DROP TABLE IF EXISTS `tushufenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tushufenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tushufenlei` varchar(200) NOT NULL COMMENT '图书分类',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tushufenlei` (`tushufenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973206105 DEFAULT CHARSET=utf8 COMMENT='图书分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tushufenlei`
--

LOCK TABLES `tushufenlei` WRITE;
/*!40000 ALTER TABLE `tushufenlei` DISABLE KEYS */;
INSERT INTO `tushufenlei` VALUES (41,'2024-02-03 15:09:05','图书分类1'),(42,'2024-02-03 15:09:05','图书分类2'),(43,'2024-02-03 15:09:05','图书分类3'),(44,'2024-02-03 15:09:05','图书分类4'),(45,'2024-02-03 15:09:05','图书分类5'),(46,'2024-02-03 15:09:05','图书分类6'),(1706973206104,'2024-02-03 15:13:25','小说类');
/*!40000 ALTER TABLE `tushufenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tushuguanliyuan`
--

DROP TABLE IF EXISTS `tushuguanliyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tushuguanliyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tushuguanliyuanzhanghao` varchar(200) NOT NULL COMMENT '图书管理员账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xingming` varchar(200) NOT NULL COMMENT '姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `shenfenzheng` varchar(200) DEFAULT NULL COMMENT '身份证',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tushuguanliyuanzhanghao` (`tushuguanliyuanzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973186267 DEFAULT CHARSET=utf8 COMMENT='图书管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tushuguanliyuan`
--

LOCK TABLES `tushuguanliyuan` WRITE;
/*!40000 ALTER TABLE `tushuguanliyuan` DISABLE KEYS */;
INSERT INTO `tushuguanliyuan` VALUES (91,'2024-02-03 15:09:05','图书管理员账号1','123456','姓名1','file/tushuguanliyuanTouxiang1.jpg','男','19819881111','身份证1'),(92,'2024-02-03 15:09:05','图书管理员账号2','123456','姓名2','file/tushuguanliyuanTouxiang2.jpg','男','19819881112','身份证2'),(93,'2024-02-03 15:09:05','图书管理员账号3','123456','姓名3','file/tushuguanliyuanTouxiang3.jpg','男','19819881113','身份证3'),(94,'2024-02-03 15:09:05','图书管理员账号4','123456','姓名4','file/tushuguanliyuanTouxiang4.jpg','男','19819881114','身份证4'),(95,'2024-02-03 15:09:05','图书管理员账号5','123456','姓名5','file/tushuguanliyuanTouxiang5.jpg','男','19819881115','身份证5'),(96,'2024-02-03 15:09:05','图书管理员账号6','123456','姓名6','file/tushuguanliyuanTouxiang6.jpg','男','19819881116','身份证6'),(1706973186266,'2024-02-03 15:13:06','2','2','2','file/1706973177183.jpg','女','13645645645','123123123123123');
/*!40000 ALTER TABLE `tushuguanliyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tushuguihai`
--

DROP TABLE IF EXISTS `tushuguihai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tushuguihai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jieyuebianhao` varchar(200) DEFAULT NULL COMMENT '借阅编号',
  `tushubianhao` varchar(200) DEFAULT NULL COMMENT '图书编号',
  `tushumingcheng` varchar(200) DEFAULT NULL COMMENT '图书名称',
  `zuozhe` varchar(200) DEFAULT NULL COMMENT '作者',
  `chubanshe` varchar(200) DEFAULT NULL COMMENT '出版社',
  `guihaishijian` datetime DEFAULT NULL COMMENT '归还时间',
  `duzhezhanghao` varchar(200) DEFAULT NULL COMMENT '读者账号',
  `duzhexingming` varchar(200) DEFAULT NULL COMMENT '读者姓名',
  `yuqi` varchar(200) DEFAULT NULL COMMENT '逾期',
  `tushuguanliyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '图书管理员账号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973412205 DEFAULT CHARSET=utf8 COMMENT='图书归还';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tushuguihai`
--

LOCK TABLES `tushuguihai` WRITE;
/*!40000 ALTER TABLE `tushuguihai` DISABLE KEYS */;
INSERT INTO `tushuguihai` VALUES (81,'2024-02-03 15:09:05','借阅编号1','图书编号1','图书名称1','作者1','出版社1','2024-02-03 23:09:05','读者账号1','读者姓名1','是','图书管理员账号1'),(82,'2024-02-03 15:09:05','借阅编号2','图书编号2','图书名称2','作者2','出版社2','2024-02-03 23:09:05','读者账号2','读者姓名2','是','图书管理员账号2'),(83,'2024-02-03 15:09:05','借阅编号3','图书编号3','图书名称3','作者3','出版社3','2024-02-03 23:09:05','读者账号3','读者姓名3','是','图书管理员账号3'),(84,'2024-02-03 15:09:05','借阅编号4','图书编号4','图书名称4','作者4','出版社4','2024-02-03 23:09:05','读者账号4','读者姓名4','是','图书管理员账号4'),(85,'2024-02-03 15:09:05','借阅编号5','图书编号5','图书名称5','作者5','出版社5','2024-02-03 23:09:05','读者账号5','读者姓名5','是','图书管理员账号5'),(86,'2024-02-03 15:09:05','借阅编号6','图书编号6','图书名称6','作者6','出版社6','2024-02-03 23:09:05','读者账号6','读者姓名6','是','图书管理员账号6'),(1706973412204,'2024-02-03 15:16:51','1706973339167','1706973212884','简爱','夏洛特','人民出版社','2024-02-03 23:16:46','1','1','否','2');
/*!40000 ALTER TABLE `tushuguihai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tushujieyue`
--

DROP TABLE IF EXISTS `tushujieyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tushujieyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jieyuebianhao` varchar(200) DEFAULT NULL COMMENT '借阅编号',
  `tushubianhao` varchar(200) NOT NULL COMMENT '图书编号',
  `tushumingcheng` varchar(200) DEFAULT NULL COMMENT '图书名称',
  `zuozhe` varchar(200) DEFAULT NULL COMMENT '作者',
  `chubanshe` varchar(200) DEFAULT NULL COMMENT '出版社',
  `jieyueshijian` datetime DEFAULT NULL COMMENT '借阅时间',
  `jieyuezhuangtai` varchar(200) DEFAULT NULL COMMENT '借阅状态',
  `duzhezhanghao` varchar(200) DEFAULT NULL COMMENT '读者账号',
  `duzhexingming` varchar(200) DEFAULT NULL COMMENT '读者姓名',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `tushuguanliyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '图书管理员账号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jieyuebianhao` (`jieyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973347755 DEFAULT CHARSET=utf8 COMMENT='图书借阅';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tushujieyue`
--

LOCK TABLES `tushujieyue` WRITE;
/*!40000 ALTER TABLE `tushujieyue` DISABLE KEYS */;
INSERT INTO `tushujieyue` VALUES (71,'2024-02-03 15:09:05','1111111111','图书编号1','图书名称1','作者1','出版社1','2024-02-03 23:09:05','已归还','读者账号1','读者姓名1','手机号码1','是','','图书管理员账号1'),(72,'2024-02-03 15:09:05','2222222222','图书编号2','图书名称2','作者2','出版社2','2024-02-03 23:09:05','已归还','读者账号2','读者姓名2','手机号码2','是','','图书管理员账号2'),(73,'2024-02-03 15:09:05','3333333333','图书编号3','图书名称3','作者3','出版社3','2024-02-03 23:09:05','已归还','读者账号3','读者姓名3','手机号码3','是','','图书管理员账号3'),(74,'2024-02-03 15:09:05','4444444444','图书编号4','图书名称4','作者4','出版社4','2024-02-03 23:09:05','已归还','读者账号4','读者姓名4','手机号码4','是','','图书管理员账号4'),(75,'2024-02-03 15:09:05','5555555555','图书编号5','图书名称5','作者5','出版社5','2024-02-03 23:09:05','已归还','读者账号5','读者姓名5','手机号码5','是','','图书管理员账号5'),(76,'2024-02-03 15:09:05','6666666666','图书编号6','图书名称6','作者6','出版社6','2024-02-03 23:09:05','已归还','读者账号6','读者姓名6','手机号码6','是','','图书管理员账号6'),(1706973347754,'2024-02-03 15:15:47','1706973339167','1706973212884','简爱','夏洛特','人民出版社','2024-02-04 23:15:39','已归还','1','1','13612312312','是','可以借','2');
/*!40000 ALTER TABLE `tushujieyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tushuxinxi`
--

DROP TABLE IF EXISTS `tushuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tushuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tushubianhao` varchar(200) NOT NULL COMMENT '图书编号',
  `tushufenlei` varchar(200) DEFAULT NULL COMMENT '图书分类',
  `tushumingcheng` varchar(200) DEFAULT NULL COMMENT '图书名称',
  `fengmian` longtext COMMENT '封面',
  `zuozhe` varchar(200) DEFAULT NULL COMMENT '作者',
  `chubanshe` varchar(200) DEFAULT NULL COMMENT '出版社',
  `tushuzhuangtai` varchar(200) DEFAULT NULL COMMENT '图书状态',
  `tushuxiangqing` longtext COMMENT '图书详情',
  `jieyueguize` longtext COMMENT '借阅规则',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  `tushuguanliyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '图书管理员账号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tushubianhao` (`tushubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1706973260208 DEFAULT CHARSET=utf8 COMMENT='图书信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tushuxinxi`
--

LOCK TABLES `tushuxinxi` WRITE;
/*!40000 ALTER TABLE `tushuxinxi` DISABLE KEYS */;
INSERT INTO `tushuxinxi` VALUES (51,'2024-02-03 15:09:05','1111111111','图书分类1','图书名称1','file/tushuxinxiFengmian1.jpg,file/tushuxinxiFengmian2.jpg,file/tushuxinxiFengmian3.jpg','作者1','出版社1','已借阅','图书详情1','借阅规则1',1,1,1,'2024-02-03 23:09:05',1,'图书管理员账号1'),(52,'2024-02-03 15:09:05','2222222222','图书分类2','图书名称2','file/tushuxinxiFengmian2.jpg,file/tushuxinxiFengmian3.jpg,file/tushuxinxiFengmian4.jpg','作者2','出版社2','已借阅','图书详情2','借阅规则2',2,2,2,'2024-02-03 23:09:05',2,'图书管理员账号2'),(53,'2024-02-03 15:09:05','3333333333','图书分类3','图书名称3','file/tushuxinxiFengmian3.jpg,file/tushuxinxiFengmian4.jpg,file/tushuxinxiFengmian5.jpg','作者3','出版社3','已借阅','图书详情3','借阅规则3',3,3,3,'2024-02-03 23:12:10',4,'图书管理员账号3'),(54,'2024-02-03 15:09:05','4444444444','图书分类4','图书名称4','file/tushuxinxiFengmian4.jpg,file/tushuxinxiFengmian5.jpg,file/tushuxinxiFengmian6.jpg','作者4','出版社4','已借阅','图书详情4','借阅规则4',4,4,4,'2024-02-03 23:09:05',4,'图书管理员账号4'),(55,'2024-02-03 15:09:05','5555555555','图书分类5','图书名称5','file/tushuxinxiFengmian5.jpg,file/tushuxinxiFengmian6.jpg,file/tushuxinxiFengmian7.jpg','作者5','出版社5','已借阅','图书详情5','借阅规则5',5,5,5,'2024-02-03 23:09:05',5,'图书管理员账号5'),(56,'2024-02-03 15:09:05','6666666666','图书分类6','图书名称6','file/tushuxinxiFengmian6.jpg,file/tushuxinxiFengmian7.jpg,file/tushuxinxiFengmian8.jpg','作者6','出版社6','已借阅','图书详情6','借阅规则6',6,6,6,'2024-02-03 23:09:05',6,'图书管理员账号6'),(1706973260207,'2024-02-03 15:14:19','1706973212884','小说类','简爱','file/1706973227678.jpg','夏洛特','人民出版社','已借阅','<p>详情详情详情详情详情详情详情详情详情详情详情详情详情详情<img src=\"http://localhost:8080/cl1623658/file/1706973250887.jpg\" alt=\"\" data-href=\"\" style=\"\"/></p>','<p>规则</p>',1,0,1,'2024-02-03 23:15:50',2,'2');
/*!40000 ALTER TABLE `tushuxinxi` ENABLE KEYS */;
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
INSERT INTO `users` VALUES (1,'2024-02-03 15:09:05','admin','admin','管理员');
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

-- Dump completed on 2024-02-21 19:57:15
