/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : electronic_mall

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 26/10/2024 13:12:17
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `link_user` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '联系人',
  `link_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '地址',
  `link_phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '电话',
  `user_id` bigint NULL DEFAULT NULL COMMENT '所属用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '地址表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (1, '程序员山山', '合肥市', '13275624577', 1);
INSERT INTO `address` VALUES (2, '张三', '北京市', '15888888888', 2);
INSERT INTO `address` VALUES (3, '张三', '上海市', '15555555555', 2);
INSERT INTO `address` VALUES (4, '张三', '新疆', '15888888888', 2);
INSERT INTO `address` VALUES (5, '哈哈', '上海浦东区508', '17033405967', 1);
INSERT INTO `address` VALUES (6, '拉拉', '广州开发区302', '13275605307', 1);
INSERT INTO `address` VALUES (7, '活活', '南京市', '15896053077', 1);

-- ----------------------------
-- Table structure for avatar
-- ----------------------------
DROP TABLE IF EXISTS `avatar`;
CREATE TABLE `avatar`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `size` bigint NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `md5` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '头像表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of avatar
-- ----------------------------
INSERT INTO `avatar` VALUES (3, 'jpg', 50, '/avatar/ebaa9a71270346348326bc4f1df53661.jpg', '98f1b2f90496317ca6f89e330bf3097f');
INSERT INTO `avatar` VALUES (4, 'jpg', 21, '/avatar/2104a6608e72422992e1913a8d864b8c.jpg', '307c99375f78c85115fbf62b5c1b47ee');
INSERT INTO `avatar` VALUES (5, 'jpg', 24, '/avatar/2d912da665134a7bb0eec8b16046d936.jpg', 'bb50fc5896d42085cc576c3ea9ae2be7');
INSERT INTO `avatar` VALUES (6, 'jpg', 65, '/avatar/86188e3fbb8c4855a4a01566ba642b66.jpg', 'e9771cf8677839b04c697e45a9dae1c1');
INSERT INTO `avatar` VALUES (7, 'jpg', 16, '/avatar/bbec3d9a35ce4d6c9a279ae17733fcd6.jpg', '7a6b5d9af55ad45fd3f1b7088403c279');

-- ----------------------------
-- Table structure for carousel
-- ----------------------------
DROP TABLE IF EXISTS `carousel`;
CREATE TABLE `carousel`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `good_id` bigint NULL DEFAULT NULL COMMENT '对应的商品id',
  `show_order` int NULL DEFAULT NULL COMMENT '播放顺序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '轮播图表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of carousel
-- ----------------------------
INSERT INTO `carousel` VALUES (3, 13, 1);
INSERT INTO `carousel` VALUES (4, 12, 2);
INSERT INTO `carousel` VALUES (5, 11, 3);

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `count` int NULL DEFAULT NULL COMMENT '数量',
  `create_time` datetime NULL DEFAULT NULL COMMENT '加入时间',
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `standard` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL,
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '购物车表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cart
-- ----------------------------
INSERT INTO `cart` VALUES (2, 1, '2024-06-25 23:00:20', 9, '电池', 1);
INSERT INTO `cart` VALUES (5, 1, '2024-06-25 23:03:03', 7, '43码', 1);
INSERT INTO `cart` VALUES (9, 1, '2024-09-23 19:34:47', 9, '电池', 1);
INSERT INTO `cart` VALUES (11, 1, '2024-10-20 12:21:04', 2, 'S 小码', 1);
INSERT INTO `cart` VALUES (12, 2, '2024-10-26 13:09:42', 2, 'S 小码', 1);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '类别名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '女装');
INSERT INTO `category` VALUES (2, '男装');
INSERT INTO `category` VALUES (10, '运动鞋');
INSERT INTO `category` VALUES (11, '休闲鞋');
INSERT INTO `category` VALUES (12, '靴子');
INSERT INTO `category` VALUES (13, '办公用品');
INSERT INTO `category` VALUES (14, '书籍');
INSERT INTO `category` VALUES (15, '笔记本');
INSERT INTO `category` VALUES (16, '手机');
INSERT INTO `category` VALUES (17, '平板电脑');
INSERT INTO `category` VALUES (18, '烹饪食材');
INSERT INTO `category` VALUES (19, '白酒');
INSERT INTO `category` VALUES (20, '茶叶');
INSERT INTO `category` VALUES (21, '咖啡');
INSERT INTO `category` VALUES (22, '宠物用品');
INSERT INTO `category` VALUES (23, '宠物饲料');
INSERT INTO `category` VALUES (24, '儿童玩具');

-- ----------------------------
-- Table structure for good
-- ----------------------------
DROP TABLE IF EXISTS `good`;
CREATE TABLE `good`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '商品名称',
  `description` varchar(1600) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '描述',
  `discount` double(10, 2) NOT NULL DEFAULT 1.00 COMMENT '折扣',
  `sales` bigint NOT NULL DEFAULT 0 COMMENT '销量',
  `sale_money` double(10, 2) NULL DEFAULT 0.00 COMMENT '销售额',
  `category_id` bigint NULL DEFAULT NULL COMMENT '分类id',
  `imgs` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '商品图片',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `recommend` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否推荐。0不推荐，1推荐',
  `is_delete` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否删除，0未删除，1删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '商品表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of good
-- ----------------------------
INSERT INTO `good` VALUES (2, '衬衫', '男春季新款休闲百搭翻领外套男中青年时尚潮流夹克衫男装上衣 绿色 XL(130-145斤)', 0.95, 68, 17391.25, 2, '/file/96ee0f0b603f4c4383501317059eca14.jpg', '2023-03-27 13:32:44', 1, 0);
INSERT INTO `good` VALUES (3, '笔记本电脑', '联想Thinkpad（独显）二手笔记本电脑T430 绘图便携轻薄本 游戏娱乐本 14英寸商务办公本 2】9新 i5 16G 120G+500G推荐款', 0.98, 5, 12245.10, 15, '/file/4833b861e42447afab017ac6acf55ff3.png', '2023-03-31 20:44:00', 1, 0);
INSERT INTO `good` VALUES (4, '运动鞋', '运动鞋男鞋春夏网面透气软弹轻质入门跑步鞋子男', 1.00, 7, 1792.00, 10, '/file/85fc9d420a104497a4b8c4ae8081f5ab.png', '2023-03-31 20:46:37', 1, 0);
INSERT INTO `good` VALUES (5, '女上衣', '酒红色圆领短袖T恤女休闲2023年新款上衣修身拼色女装S8220334 白色 XL', 0.80, 3, 348.00, 1, '/file/aa11a3d0d0b74647bd8b8b2f2f735815.jpg', '2023-03-31 20:47:59', 1, 0);
INSERT INTO `good` VALUES (6, '零食大礼包', '零食大礼包', 1.00, 0, 0.00, 18, '/file/deb380367d26404d8565d72b12d1d53e.jpg', '2023-03-31 20:48:51', 1, 0);
INSERT INTO `good` VALUES (7, '休闲鞋', '男士运动休闲鞋软底网面鞋健步鞋黑灰色42', 0.96, 2, 220.80, 11, '/file/7995078bd141466ba1fc4e24c31732c8.jpg', '2023-03-31 20:49:36', 1, 0);
INSERT INTO `good` VALUES (8, '新款手表', '新款手表', 52.00, 0, 0.00, 13, '/file/0c059ad7c4334a7bbe1ee28bd643a3bb.jpg', '2024-06-25 22:02:20', 1, 0);
INSERT INTO `good` VALUES (9, '玩具飞机', '好玩的玩具飞机', 1.00, 5, 340.00, 24, '/file/7962ec8e467c4f41b1d9d96fa83a5cb2.jpg', '2024-06-25 22:13:28', 1, 0);
INSERT INTO `good` VALUES (10, '轮盘图', '1111', 1.00, 0, 0.00, 24, '/file/19de5bbdde974a85b25a69afafebbf2a.png', '2024-10-26 12:43:38', 0, 1);
INSERT INTO `good` VALUES (11, '薯片', '2024年新款上市，健康食品', 1.00, 0, 0.00, 18, '/file/581c529f5ee5413b897deda4f3ee9297.jpg', '2024-10-26 12:55:30', 0, 0);
INSERT INTO `good` VALUES (12, '华为30', '2024新款', 1.00, 0, 0.00, 16, '/file/c19623ea55b64262ad4cfb29be6aa5ca.jpg', '2024-10-26 13:00:55', 0, 0);
INSERT INTO `good` VALUES (13, '水杯', '秋冬必备', 1.00, 0, 0.00, 13, '/file/8e5fb571cb474f30a0b25dead7818fc9.jpg', '2024-10-26 13:01:43', 0, 0);

-- ----------------------------
-- Table structure for good_standard
-- ----------------------------
DROP TABLE IF EXISTS `good_standard`;
CREATE TABLE `good_standard`  (
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '规格',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `store` bigint NULL DEFAULT NULL COMMENT '库存'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '商品规格表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of good_standard
-- ----------------------------
INSERT INTO `good_standard` VALUES (9, '电池', 68.00, 883);
INSERT INTO `good_standard` VALUES (8, '充电', 52.00, 1);
INSERT INTO `good_standard` VALUES (8, '电池', 15.00, 2);
INSERT INTO `good_standard` VALUES (7, '43码', 115.00, 148);
INSERT INTO `good_standard` VALUES (4, '41码', 256.00, 193);
INSERT INTO `good_standard` VALUES (4, '42码', 256.00, 200);
INSERT INTO `good_standard` VALUES (2, 'S 小码', 5.00, 464);
INSERT INTO `good_standard` VALUES (2, 'M 中码', 129.00, 496);
INSERT INTO `good_standard` VALUES (6, '一箱子', 200.00, 20);
INSERT INTO `good_standard` VALUES (6, '五箱子', 200.00, 400);
INSERT INTO `good_standard` VALUES (3, '64G', 60.00, 45);
INSERT INTO `good_standard` VALUES (5, '白色', 2000.00, 297);
INSERT INTO `good_standard` VALUES (5, '红色', 3000.00, 10);
INSERT INTO `good_standard` VALUES (10, '1', 80000.00, 3);
INSERT INTO `good_standard` VALUES (12, '32G', 9000.00, 30);
INSERT INTO `good_standard` VALUES (13, '蓝色', 10000.00, 30);
INSERT INTO `good_standard` VALUES (11, '600克', 7000.00, 30);

-- ----------------------------
-- Table structure for icon
-- ----------------------------
DROP TABLE IF EXISTS `icon`;
CREATE TABLE `icon`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '图标的识别码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '图标表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of icon
-- ----------------------------
INSERT INTO `icon` VALUES (1, '&#xe600;');
INSERT INTO `icon` VALUES (15, '&#xe617;');
INSERT INTO `icon` VALUES (16, '&#xe709;');
INSERT INTO `icon` VALUES (17, '&#xe601;');
INSERT INTO `icon` VALUES (18, '&#xe618;');
INSERT INTO `icon` VALUES (19, '&#xe602;');
INSERT INTO `icon` VALUES (21, '&#xe606;');

-- ----------------------------
-- Table structure for icon_category
-- ----------------------------
DROP TABLE IF EXISTS `icon_category`;
CREATE TABLE `icon_category`  (
  `category_id` bigint NOT NULL COMMENT '分类id',
  `icon_id` bigint NOT NULL COMMENT '图标id',
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '商品分类 - 图标关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of icon_category
-- ----------------------------
INSERT INTO `icon_category` VALUES (1, 1);
INSERT INTO `icon_category` VALUES (2, 1);
INSERT INTO `icon_category` VALUES (10, 15);
INSERT INTO `icon_category` VALUES (11, 15);
INSERT INTO `icon_category` VALUES (12, 15);
INSERT INTO `icon_category` VALUES (13, 16);
INSERT INTO `icon_category` VALUES (14, 16);
INSERT INTO `icon_category` VALUES (15, 17);
INSERT INTO `icon_category` VALUES (16, 17);
INSERT INTO `icon_category` VALUES (17, 17);
INSERT INTO `icon_category` VALUES (18, 18);
INSERT INTO `icon_category` VALUES (19, 19);
INSERT INTO `icon_category` VALUES (20, 19);
INSERT INTO `icon_category` VALUES (21, 19);
INSERT INTO `icon_category` VALUES (22, 21);
INSERT INTO `icon_category` VALUES (23, 21);
INSERT INTO `icon_category` VALUES (24, 21);

-- ----------------------------
-- Table structure for order_goods
-- ----------------------------
DROP TABLE IF EXISTS `order_goods`;
CREATE TABLE `order_goods`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单id',
  `good_id` bigint NULL DEFAULT NULL COMMENT '商品id',
  `count` int NULL DEFAULT NULL COMMENT '数量',
  `standard` varchar(1600) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '规格',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8 COLLATE = utf8_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_goods
-- ----------------------------
INSERT INTO `order_goods` VALUES (9, 9, 2, 3, 'M 中码');
INSERT INTO `order_goods` VALUES (10, 10, 2, 3, 'L 大码');
INSERT INTO `order_goods` VALUES (11, 11, 3, 2, '64G');
INSERT INTO `order_goods` VALUES (12, 12, 5, 3, '白色');
INSERT INTO `order_goods` VALUES (13, 13, 9, 3, '电池');
INSERT INTO `order_goods` VALUES (14, 14, 4, 4, '41码');
INSERT INTO `order_goods` VALUES (15, 15, 9, 1, '电池');
INSERT INTO `order_goods` VALUES (16, 16, 3, 3, '64G');
INSERT INTO `order_goods` VALUES (17, 17, 2, 1, 'M 中码');
INSERT INTO `order_goods` VALUES (18, 18, 2, 1, 'S 小码');
INSERT INTO `order_goods` VALUES (19, 19, 2, 32, 'S 小码');
INSERT INTO `order_goods` VALUES (20, 20, 2, 1, 'S 小码');
INSERT INTO `order_goods` VALUES (21, 21, 9, 1, '电池');
INSERT INTO `order_goods` VALUES (22, 22, 7, 2, '43码');
INSERT INTO `order_goods` VALUES (23, 23, 2, 2, 'S 小码');
INSERT INTO `order_goods` VALUES (24, 24, 4, 3, '41码');

-- ----------------------------
-- Table structure for standard
-- ----------------------------
DROP TABLE IF EXISTS `standard`;
CREATE TABLE `standard`  (
  `goodId` bigint NOT NULL COMMENT '商品id',
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '商品规格',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '该规格的价格',
  `store` bigint NULL DEFAULT NULL COMMENT '该规格的库存',
  PRIMARY KEY (`goodId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '规格表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of standard
-- ----------------------------

-- ----------------------------
-- Table structure for sys_file
-- ----------------------------
DROP TABLE IF EXISTS `sys_file`;
CREATE TABLE `sys_file`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '文件名称',
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '文件类型',
  `size` bigint NULL DEFAULT NULL COMMENT '大小',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '文件路径',
  `is_delete` tinyint(1) NULL DEFAULT NULL COMMENT '是否删除',
  `enable` tinyint(1) NULL DEFAULT NULL COMMENT '是否启用',
  `md5` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT 'md5值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '系统文件表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_file
-- ----------------------------
INSERT INTO `sys_file` VALUES (7, '07.jpg', 'jpg', 1814, '/file/7dfd10628edc4b4e97de19c1cb86585e.jpg', 0, 0, '04271616ebc6914643c3af592dd58bef');
INSERT INTO `sys_file` VALUES (8, '9a49edb823cc4cb799cb3438a7419a83.jpg', 'jpg', 132, '/file/2b6249b9ba24491a9048c1e8c0b5256e.jpg', 0, 0, 'f11ed5acc29b90770a453eceb7524712');
INSERT INTO `sys_file` VALUES (9, '9a49edb823cc4cb799cb3438a7419a83.jpg', 'jpg', 132, '/file/2b6249b9ba24491a9048c1e8c0b5256e.jpg', 0, 0, 'f11ed5acc29b90770a453eceb7524712');
INSERT INTO `sys_file` VALUES (10, '9a49edb823cc4cb799cb3438a7419a83.jpg', 'jpg', 132, '/file/2b6249b9ba24491a9048c1e8c0b5256e.jpg', 0, 0, 'f11ed5acc29b90770a453eceb7524712');
INSERT INTO `sys_file` VALUES (11, '9a49edb823cc4cb799cb3438a7419a83.jpg', 'jpg', 132, '/file/2b6249b9ba24491a9048c1e8c0b5256e.jpg', 0, 0, 'f11ed5acc29b90770a453eceb7524712');
INSERT INTO `sys_file` VALUES (12, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (13, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (14, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (15, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (16, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (17, '5a776cc21c1b407bbd2595a7af726a61.jpg', 'jpg', 846, '/file/0e8132c00dc6484faa18b2d1487b34ec.jpg', 0, 0, '8f0a34a66bbc1a794b7c138897a66dad');
INSERT INTO `sys_file` VALUES (18, '02.jpg', 'jpg', 33, '/file/84ad8a9829424254811ce2220edc2d3b.jpg', 0, 0, 'fcf09e93c497c75cf2b3656f80f997cc');
INSERT INTO `sys_file` VALUES (19, '01.jpg', 'jpg', 26, '/file/cef757d124ec4b169cffd65de5e3c47c.jpg', 0, 0, 'd5b6bb3b068c1980d77c59079248a4a4');
INSERT INTO `sys_file` VALUES (20, '03.jpg', 'jpg', 22, '/file/7791be8ea1ee4aa0a149ae8e75c857d6.jpg', 0, 0, '75e8b3e8790e514fb799857f636a1623');
INSERT INTO `sys_file` VALUES (21, '04.jpg', 'jpg', 25, '/file/867aaf026b684b1e8b1a10c87e31df7e.jpg', 0, 0, '1d7397d5a4ce0995f711a1484d593f44');
INSERT INTO `sys_file` VALUES (22, '05.jpg', 'jpg', 19, '/file/f9f26a01e13d4ba68d7f7bd12df282e0.jpg', 0, 0, 'b2d243af2652abf08a491074c8f099ea');
INSERT INTO `sys_file` VALUES (23, '06.jpg', 'jpg', 11, '/file/286aa7816325455b8cdcd522aca833fe.jpg', 0, 0, 'c160a645c3dacb58ffb123a4239dcb50');
INSERT INTO `sys_file` VALUES (24, 'long-sleeved-polo-shirt-7420118_1280.png', 'png', 86, '/file/ec601323704a4b749a237dc2830d4e14.png', 0, 0, '4979ae07e703c61071f41e2d1ad2165a');
INSERT INTO `sys_file` VALUES (25, 'footwear-5408643_1280.jpg', 'jpg', 152, '/file/5e9e760286294f90ad8e4ae8237fac82.jpg', 0, 0, '21fcad8f9248c17a9f07d6a9b9a985ec');
INSERT INTO `sys_file` VALUES (26, 'O1CN01STm8GT2Jn1NN6PwY0_!!867389465.png', 'png', 86, '/file/40a2f86195924381b83aee4b3af39346.png', 0, 0, 'd191ab7e5a404e30793c4d1765ed088c');
INSERT INTO `sys_file` VALUES (27, '鞋10.png', 'png', 74, '/file/4f6fd81d9ae740708447f84cb0e9e991.png', 0, 0, 'eed55fe8799317937e369c512d3d06b7');
INSERT INTO `sys_file` VALUES (28, '衣服.png', 'png', 42, '/file/05f2e6bc925041a49daf6152b7d49c0c.png', 0, 0, 'ec597f51ab4782a0aaec69490594ce34');
INSERT INTO `sys_file` VALUES (29, '鞋07.png', 'png', 83, '/file/f9dee7eaea0b4588994dc9817c64c957.png', 0, 0, '7d2605ff2fe1b111634791b65bf8b515');
INSERT INTO `sys_file` VALUES (30, '平板电脑.png', 'png', 149, '/file/dc991afab0044591b76e70cda0299a7e.png', 0, 0, 'ff652889cddbbf4ab7a8c66b1630671d');
INSERT INTO `sys_file` VALUES (31, '酒.png', 'png', 5, '/file/f6fe45c8b51a496988feb4dc6f97fdb2.png', 0, 0, '0018f4281f3cfe06409a89d41e612093');
INSERT INTO `sys_file` VALUES (32, '酒.png', 'png', 9, '/file/d0e85d2231f74393b030d2f036a8e8a8.png', 0, 0, 'f8ba4a5b03734c06a34ed601c63bb654');
INSERT INTO `sys_file` VALUES (33, '手表.png', 'png', 5, '/file/08da8d7ee40445ffa61a761760f26295.png', 0, 0, 'c8bfdcae6ec0b0051a1abc3f6c321352');
INSERT INTO `sys_file` VALUES (34, '手表.png', 'png', 57, '/file/b3d759ef15d64d63aa9fba23104642db.png', 0, 0, '0282745716aa4050f8c8c66e625f75f6');
INSERT INTO `sys_file` VALUES (35, '酒.png', 'png', 11, '/file/dc7bf9ac59294002a237ff22b2f7ae8c.png', 0, 0, '087f06ccd4aeec7cda89a45e63d7bb49');
INSERT INTO `sys_file` VALUES (36, '玩具飞机.png', 'png', 34, '/file/eee9a5bd17c44eaf93c3b1d233d8f0cf.png', 0, 0, '3514368f13aa84d4f3e60895060b8538');
INSERT INTO `sys_file` VALUES (37, '0165aa57d37c320000012e7ecc96e9.jpg@2o.jpg', 'jpg', 396, '/file/ac2f02b2fe6341918c918dbd3369dce0.jpg', 0, 0, '43c67d97a6d58171777f70b33adaa4d4');
INSERT INTO `sys_file` VALUES (38, '飞机.jpg', 'jpg', 211, '/file/7962ec8e467c4f41b1d9d96fa83a5cb2.jpg', 0, 0, '4a259017c8453f1405c9069d40d11e97');
INSERT INTO `sys_file` VALUES (39, '飞机.jpg', 'jpg', 211, '/file/7962ec8e467c4f41b1d9d96fa83a5cb2.jpg', 0, 0, '4a259017c8453f1405c9069d40d11e97');
INSERT INTO `sys_file` VALUES (40, '手表.jpg', 'jpg', 3377, '/file/0c059ad7c4334a7bbe1ee28bd643a3bb.jpg', 0, 0, '82a8e5e01a5d7592b712bd1d21cb37c9');
INSERT INTO `sys_file` VALUES (41, '休闲鞋.jpg', 'jpg', 216, '/file/7995078bd141466ba1fc4e24c31732c8.jpg', 0, 0, '82b243c907f6d985e3ed27dc3045c473');
INSERT INTO `sys_file` VALUES (42, '零食大礼包.jpg', 'jpg', 937, '/file/deb380367d26404d8565d72b12d1d53e.jpg', 0, 0, '3e59d8171a31b933f4d2cc06c904d1df');
INSERT INTO `sys_file` VALUES (43, '上衣.jpg', 'jpg', 14, '/file/aa11a3d0d0b74647bd8b8b2f2f735815.jpg', 0, 0, '0543e73d4bb8da3080aa88e289e98f4b');
INSERT INTO `sys_file` VALUES (44, '运动鞋.png', 'png', 3061, '/file/85fc9d420a104497a4b8c4ae8081f5ab.png', 0, 0, '6e246c3a547ab40ba4680e46b6881317');
INSERT INTO `sys_file` VALUES (45, '笔记本.png', 'png', 1267, '/file/4833b861e42447afab017ac6acf55ff3.png', 0, 0, '7212f8152d09681ac259d67c81ed7066');
INSERT INTO `sys_file` VALUES (46, '衬衫.jpg', 'jpg', 189, '/file/96ee0f0b603f4c4383501317059eca14.jpg', 0, 0, '82b99160c6cf2f663f3fd0c36f584c5a');
INSERT INTO `sys_file` VALUES (47, '0955c9683140ccf913b6587fcce5ba94642f99f0b86a3a464f0bc15b48282bbe.png', 'png', 312, '/file/19de5bbdde974a85b25a69afafebbf2a.png', 0, 0, '9e41682edeeda3c0b2900aa49b45fede');
INSERT INTO `sys_file` VALUES (48, '0955c9683140ccf913b6587fcce5ba94642f99f0b86a3a464f0bc15b48282bbe.png', 'png', 503, '/file/fe65df0055784dc3b41d56207cdb5edc.png', 0, 0, '898ed5b7920d7d0891ff2c59b07f517e');
INSERT INTO `sys_file` VALUES (49, 'bg71.jpg', 'jpg', 1869, '/file/c19623ea55b64262ad4cfb29be6aa5ca.jpg', 0, 0, 'c19c5fbb2bfb883e2634093da7f570ea');
INSERT INTO `sys_file` VALUES (50, '100sh.jpg', 'jpg', 1320, '/file/8e5fb571cb474f30a0b25dead7818fc9.jpg', 0, 0, '2770e978ffa88acaa1b54adfd1d12c9e');
INSERT INTO `sys_file` VALUES (51, 'k-upz6.jpg', 'jpg', 23, '/file/581c529f5ee5413b897deda4f3ee9297.jpg', 0, 0, '65470c5c49b591fddc4eab1cd4ec5411');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '密码',
  `nickname` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '昵称',
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '手机号码',
  `address` varchar(1600) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '地址',
  `avatar_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '头像链接',
  `role` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '管理员', '123@qq.com', '13333333333', '合肥', '/avatar/bbec3d9a35ce4d6c9a279ae17733fcd6.jpg', 'admin');
INSERT INTO `sys_user` VALUES (2, 'user', 'e10adc3949ba59abbe56e057f20f883e', '新用户', '1234@qq.com', '15888888888', NULL, '/avatar/2104a6608e72422992e1913a8d864b8c.jpg', 'user');

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '订单号',
  `total_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总价',
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  `link_user` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '联系人',
  `link_phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '联系电话',
  `link_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '地址',
  `state` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NULL DEFAULT NULL COMMENT '订单状态',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8 COLLATE = utf8_bin COMMENT = '订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_order
-- ----------------------------
INSERT INTO `t_order` VALUES (9, '20230331223822860904', 367.65, 2, '张三', '15888888888', '新疆', '已收货', '2023-03-31 22:38:22');
INSERT INTO `t_order` VALUES (10, '20230331230812283586', 367.65, 2, '张三', '15555555555', '上海市', '已收货', '2023-03-31 23:08:12');
INSERT INTO `t_order` VALUES (11, '20240625230243632909', 4898.04, 1, '程序员山山', '13275624577', '合肥市', '已支付', '2024-06-25 23:02:43');
INSERT INTO `t_order` VALUES (12, '20240625230255642675', 348.00, 1, '程序员山山', '13275624577', '合肥市', '已发货', '2024-06-25 23:02:55');
INSERT INTO `t_order` VALUES (13, '20240625230856486928', 204.00, 1, '程序员山山', '13275624577', '合肥市', '已支付', '2024-06-25 23:08:56');
INSERT INTO `t_order` VALUES (14, '20240625230928348981', 1024.00, 1, '程序员山山', '13275624577', '合肥市', '已收货', '2024-06-25 23:09:28');
INSERT INTO `t_order` VALUES (15, '20240923193453418569', 68.00, 1, '程序员山山', '13275624577', '合肥市', '已支付', '2024-09-23 19:34:53');
INSERT INTO `t_order` VALUES (16, '20240923193504162562', 7347.06, 1, '程序员山山', '13275624577', '合肥市', '已收货', '2024-09-23 19:35:04');
INSERT INTO `t_order` VALUES (17, '20240923193632837779', 122.55, 2, '张三', '15555555555', '上海市', '已支付', '2024-09-23 19:36:32');
INSERT INTO `t_order` VALUES (18, '20241020014911462141', 122.55, 1, '程序员山山', '13275624577', '合肥市', '已发货', '2024-10-20 01:49:11');
INSERT INTO `t_order` VALUES (19, '20241020014939114585', 3921.60, 1, '程序员山山', '13275624577', '合肥市', '已发货', '2024-10-20 01:49:39');
INSERT INTO `t_order` VALUES (20, '20241020122110303404', 4.75, 1, '哈哈', '17033405967', '上海浦东区508', '已支付', '2024-10-20 12:21:10');
INSERT INTO `t_order` VALUES (21, '20241020122122929825', 68.00, 1, '拉拉', '13275605307', '广州开发区302', '已发货', '2024-10-20 12:21:22');
INSERT INTO `t_order` VALUES (22, '20241020122137881559', 220.80, 1, '程序员山山', '13275624577', '合肥市', '已发货', '2024-10-20 12:21:37');
INSERT INTO `t_order` VALUES (23, '20241026130946777937', 9.50, 1, '哈哈', '17033405967', '上海浦东区508', '已发货', '2024-10-26 13:09:46');
INSERT INTO `t_order` VALUES (24, '20241026130958738561', 768.00, 1, '拉拉', '13275605307', '广州开发区302', '已收货', '2024-10-26 13:09:58');

SET FOREIGN_KEY_CHECKS = 1;
