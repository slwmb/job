/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50562
Source Host           : localhost:3306
Source Database       : wangshangqiuzhi

Target Server Type    : MYSQL
Target Server Version : 50562
File Encoding         : 65001

Date: 2025-08-15 11:38:19
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `bianhuantu`
-- ----------------------------
DROP TABLE IF EXISTS `bianhuantu`;
CREATE TABLE `bianhuantu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `mingcheng` varchar(50) DEFAULT NULL,
  `tupian` varchar(50) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of bianhuantu
-- ----------------------------
INSERT INTO `bianhuantu` VALUES ('2', 'C名称', '/files/download/87', '2025-03-15 14:22:47');
INSERT INTO `bianhuantu` VALUES ('3', 'N名称', '/files/download/48', '2025-03-15 14:22:47');
INSERT INTO `bianhuantu` VALUES ('4', 'Q名称', '/files/download/89', '2025-03-15 14:22:47');

-- ----------------------------
-- Table structure for `collect`
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `shangpinxinxiID` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES ('22', '11', '3');
INSERT INTO `collect` VALUES ('23', '11', '11');
INSERT INTO `collect` VALUES ('24', '11', '4');
INSERT INTO `collect` VALUES ('25', '12', '8');

-- ----------------------------
-- Table structure for `file`
-- ----------------------------
DROP TABLE IF EXISTS `file`;
CREATE TABLE `file` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `originName` varchar(255) DEFAULT NULL,
  `fileName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of file
-- ----------------------------
INSERT INTO `file` VALUES ('1', 'bht1.jpg', 'bht1.jpg');
INSERT INTO `file` VALUES ('2', 'bht2.jpg', 'bht2.jpg');
INSERT INTO `file` VALUES ('3', 'bht3.jpg', 'bht3.jpg');
INSERT INTO `file` VALUES ('4', 'bht4.jpg', 'bht4.jpg');
INSERT INTO `file` VALUES ('5', 'bht5.jpg', 'bht5.jpg');
INSERT INTO `file` VALUES ('6', 'qiyexinxi1.jpg', 'qiyexinxi1.jpg');
INSERT INTO `file` VALUES ('7', 'qiyexinxi2.jpg', 'qiyexinxi2.jpg');
INSERT INTO `file` VALUES ('8', 'qiyexinxi3.jpg', 'qiyexinxi3.jpg');
INSERT INTO `file` VALUES ('9', 'qiyexinxi4.jpg', 'qiyexinxi4.jpg');
INSERT INTO `file` VALUES ('10', 'qiyexinxi5.jpg', 'qiyexinxi5.jpg');
INSERT INTO `file` VALUES ('11', 'qiyexinxi6.jpg', 'qiyexinxi6.jpg');
INSERT INTO `file` VALUES ('12', 'qiyexinxi7.jpg', 'qiyexinxi7.jpg');
INSERT INTO `file` VALUES ('13', 'qiyexinxi8.jpg', 'qiyexinxi8.jpg');
INSERT INTO `file` VALUES ('14', 'qiyexinxi9.jpg', 'qiyexinxi9.jpg');
INSERT INTO `file` VALUES ('15', 'qiyexinxi10.jpg', 'qiyexinxi10.jpg');
INSERT INTO `file` VALUES ('16', 'yonghuxinxi1.jpg', 'yonghuxinxi1.jpg');
INSERT INTO `file` VALUES ('17', 'yonghuxinxi2.jpg', 'yonghuxinxi2.jpg');
INSERT INTO `file` VALUES ('18', 'yonghuxinxi3.jpg', 'yonghuxinxi3.jpg');
INSERT INTO `file` VALUES ('19', 'yonghuxinxi4.jpg', 'yonghuxinxi4.jpg');
INSERT INTO `file` VALUES ('20', 'yonghuxinxi5.jpg', 'yonghuxinxi5.jpg');
INSERT INTO `file` VALUES ('21', 'yonghuxinxi6.jpg', 'yonghuxinxi6.jpg');
INSERT INTO `file` VALUES ('22', 'yonghuxinxi7.jpg', 'yonghuxinxi7.jpg');
INSERT INTO `file` VALUES ('23', 'yonghuxinxi8.jpg', 'yonghuxinxi8.jpg');
INSERT INTO `file` VALUES ('24', 'yonghuxinxi9.jpg', 'yonghuxinxi9.jpg');
INSERT INTO `file` VALUES ('25', 'yonghuxinxi10.jpg', 'yonghuxinxi10.jpg');
INSERT INTO `file` VALUES ('26', 'gangweixinxi1.jpg', 'gangweixinxi1.jpg');
INSERT INTO `file` VALUES ('27', 'gangweixinxi2.jpg', 'gangweixinxi2.jpg');
INSERT INTO `file` VALUES ('28', 'gangweixinxi3.jpg', 'gangweixinxi3.jpg');
INSERT INTO `file` VALUES ('29', 'gangweixinxi4.jpg', 'gangweixinxi4.jpg');
INSERT INTO `file` VALUES ('30', 'gangweixinxi5.jpg', 'gangweixinxi5.jpg');
INSERT INTO `file` VALUES ('31', 'gangweixinxi6.jpg', 'gangweixinxi6.jpg');
INSERT INTO `file` VALUES ('32', 'gangweixinxi7.jpg', 'gangweixinxi7.jpg');
INSERT INTO `file` VALUES ('33', 'gangweixinxi8.jpg', 'gangweixinxi8.jpg');
INSERT INTO `file` VALUES ('34', 'gangweixinxi9.jpg', 'gangweixinxi9.jpg');
INSERT INTO `file` VALUES ('35', 'gangweixinxi10.jpg', 'gangweixinxi10.jpg');
INSERT INTO `file` VALUES ('36', 'jianlixinxi1.jpg', 'jianlixinxi1.jpg');
INSERT INTO `file` VALUES ('37', 'jianlixinxi2.jpg', 'jianlixinxi2.jpg');
INSERT INTO `file` VALUES ('38', 'jianlixinxi3.jpg', 'jianlixinxi3.jpg');
INSERT INTO `file` VALUES ('39', 'jianlixinxi4.jpg', 'jianlixinxi4.jpg');
INSERT INTO `file` VALUES ('40', 'jianlixinxi5.jpg', 'jianlixinxi5.jpg');
INSERT INTO `file` VALUES ('41', 'jianlixinxi6.jpg', 'jianlixinxi6.jpg');
INSERT INTO `file` VALUES ('42', 'jianlixinxi7.jpg', 'jianlixinxi7.jpg');
INSERT INTO `file` VALUES ('43', 'jianlixinxi8.jpg', 'jianlixinxi8.jpg');
INSERT INTO `file` VALUES ('44', 'jianlixinxi9.jpg', 'jianlixinxi9.jpg');
INSERT INTO `file` VALUES ('45', 'jianlixinxi10.jpg', 'jianlixinxi10.jpg');
INSERT INTO `file` VALUES ('46', '25f547eb7e3a5e851c9cd859fb6e706f.jpg', '25f547eb7e3a5e851c9cd859fb6e706f1711088991091.jpg');
INSERT INTO `file` VALUES ('47', '350.jpg', '3501711088996658.jpg');
INSERT INTO `file` VALUES ('48', 'R-C (3).jpg', 'R-C (3)1711089000809.jpg');
INSERT INTO `file` VALUES ('49', 'R-C (4).jpg', 'R-C (4)1711089009799.jpg');
INSERT INTO `file` VALUES ('50', '1.jpg', '11711089023067.jpg');
INSERT INTO `file` VALUES ('51', '1BEAA53E-B0EB-3FB7-DCE8-B3D66A5D6771.jpg', '1BEAA53E-B0EB-3FB7-DCE8-B3D66A5D67711711089051415.jpg');
INSERT INTO `file` VALUES ('52', 'R-C (1).jpg', 'R-C (1)1711089055715.jpg');
INSERT INTO `file` VALUES ('53', 'R-C (2).jpg', 'R-C (2)1711089059726.jpg');
INSERT INTO `file` VALUES ('54', 'R-C (3).jpg', 'R-C (3)1711089063349.jpg');
INSERT INTO `file` VALUES ('55', 'R-C.jpg', 'R-C1711089066538.jpg');
INSERT INTO `file` VALUES ('56', '1.jpg', '11711089092755.jpg');
INSERT INTO `file` VALUES ('57', '2.jpg', '21711089097036.jpg');
INSERT INTO `file` VALUES ('58', '32970343_091921272129_2.jpg', '32970343_091921272129_21711089104545.jpg');
INSERT INTO `file` VALUES ('59', '32970343_093203285129_2.jpg', '32970343_093203285129_21711089107928.jpg');
INSERT INTO `file` VALUES ('60', 'R-C.jpg', 'R-C1711089118050.jpg');
INSERT INTO `file` VALUES ('61', '1BEAA53E-B0EB-3FB7-DCE8-B3D66A5D6771.jpg', '1BEAA53E-B0EB-3FB7-DCE8-B3D66A5D67711711089158624.jpg');
INSERT INTO `file` VALUES ('62', 'R-C (1).jpg', 'R-C (1)1711089162935.jpg');
INSERT INTO `file` VALUES ('63', 'R-C (2).jpg', 'R-C (2)1711089167111.jpg');
INSERT INTO `file` VALUES ('64', 'R-C (3).jpg', 'R-C (3)1711089170709.jpg');
INSERT INTO `file` VALUES ('65', 'R-C.jpg', 'R-C1711089174845.jpg');
INSERT INTO `file` VALUES ('66', 'R-C (2).jpg', 'R-C (2)1711089299864.jpg');
INSERT INTO `file` VALUES ('67', 'be295b4c2b54ed98e5f7d92b441ac227.jpg', 'be295b4c2b54ed98e5f7d92b441ac2271711089306021.jpg');
INSERT INTO `file` VALUES ('68', 'ed616c42c606555032c63e518e95e6b1.jpg', 'ed616c42c606555032c63e518e95e6b11711089312607.jpg');
INSERT INTO `file` VALUES ('69', 'ed616c42c606555032c63e518e95e6b1.jpg', 'ed616c42c606555032c63e518e95e6b11711089322772.jpg');
INSERT INTO `file` VALUES ('70', 'R-C (2).jpg', 'R-C (2)1711089329387.jpg');
INSERT INTO `file` VALUES ('71', 'R-C (3).jpg', 'R-C (3)1711089334410.jpg');
INSERT INTO `file` VALUES ('72', 'true.jpg', 'true1711089339319.jpg');
INSERT INTO `file` VALUES ('73', 'R-C (2).jpg', 'R-C (2)1711089345090.jpg');
INSERT INTO `file` VALUES ('74', 'R-C (3).jpg', 'R-C (3)1711089350730.jpg');
INSERT INTO `file` VALUES ('75', 'R-C (2).jpg', 'R-C (2)1711089357370.jpg');
INSERT INTO `file` VALUES ('76', '11.zip', '111711090328365.zip');
INSERT INTO `file` VALUES ('77', '11.zip', '111711094423889.zip');
INSERT INTO `file` VALUES ('78', '11.zip', '111711094427967.zip');
INSERT INTO `file` VALUES ('79', '11.zip', '111711094431665.zip');
INSERT INTO `file` VALUES ('80', '11.zip', '111711094436954.zip');
INSERT INTO `file` VALUES ('81', '11.zip', '111711094441928.zip');
INSERT INTO `file` VALUES ('82', '11.zip', '111711094531689.zip');
INSERT INTO `file` VALUES ('83', 'CvyGsGUPh6.jpg', 'CvyGsGUPh61711605576480.jpg');
INSERT INTO `file` VALUES ('84', 'R-C (1).jpg', 'R-C (1)1711605600838.jpg');
INSERT INTO `file` VALUES ('85', 'OIP-C (2).jpg', 'OIP-C (2)1711605606280.jpg');
INSERT INTO `file` VALUES ('86', '11.zip', '111711606175828.zip');
INSERT INTO `file` VALUES ('87', '1.jpg', '11711607913123.jpg');
INSERT INTO `file` VALUES ('88', 'R-C (3).jpg', 'R-C (3)1711607916891.jpg');
INSERT INTO `file` VALUES ('89', '350.jpg', '3501711607918851.jpg');
INSERT INTO `file` VALUES ('90', 'url.txt', 'url1755221886599.txt');
INSERT INTO `file` VALUES ('91', '检查.txt', '检查1755226636097.txt');

-- ----------------------------
-- Table structure for `gangweituijian`
-- ----------------------------
DROP TABLE IF EXISTS `gangweituijian`;
CREATE TABLE `gangweituijian` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `yonghuming` varchar(50) DEFAULT NULL COMMENT '用户名',
  `gangwei_id` int(11) DEFAULT NULL COMMENT '岗位ID',
  `tuijian_score` decimal(5,2) DEFAULT '0.00' COMMENT '推荐分数',
  `click_count` int(11) DEFAULT '0' COMMENT '点击次数',
  `apply_count` int(11) DEFAULT '0' COMMENT '申请次数',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_job` (`yonghuming`,`gangwei_id`)
) ENGINE=InnoDB DEFAULT CHARSET=gb2312 COMMENT='岗位推荐历史表';

-- ----------------------------
-- Records of gangweituijian
-- ----------------------------

-- ----------------------------
-- Table structure for `gangweixinxi`
-- ----------------------------
DROP TABLE IF EXISTS `gangweixinxi`;
CREATE TABLE `gangweixinxi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gangweimingcheng` varchar(50) DEFAULT NULL,
  `gongzuodidian` varchar(50) DEFAULT NULL,
  `gongzuoshijian` varchar(50) DEFAULT NULL,
  `xuqiurenshu` varchar(50) DEFAULT NULL,
  `xinzi` varchar(50) DEFAULT NULL,
  `gangweimiaoshu` varchar(500) DEFAULT NULL,
  `tupian` varchar(50) DEFAULT NULL,
  `qiyehao` varchar(50) DEFAULT NULL,
  `qiyemingcheng` varchar(50) DEFAULT NULL,
  `fuzeren` varchar(50) DEFAULT NULL,
  `lianxidianhua` varchar(50) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `gangweileibie` varchar(50) DEFAULT NULL COMMENT '岗位类别',
  `jingyan` varchar(50) DEFAULT NULL COMMENT '经验要求',
  `xueli` varchar(50) DEFAULT NULL COMMENT '学历要求',
  `jibie` varchar(50) DEFAULT NULL COMMENT '岗位级别',
  `tags` varchar(200) DEFAULT NULL COMMENT '技能标签',
  `recommend_score` decimal(5,2) DEFAULT '0.00' COMMENT '推荐分数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of gangweixinxi
-- ----------------------------
INSERT INTO `gangweixinxi` VALUES ('2', '收银员', '河滨东路139号', '2024-4-7', '49', '3200', '负责日常收银工作，包括现金、刷卡、移动支付等结算方式，确保账目准确无误。', '/files/download/66', '016', '大小姐有限公司', '026', '13544655202', '2025-03-15 14:22:48', '服务类', '无经验', '高中', '初级', '收银,财务,服务态度,沟通能力', '0.00');
INSERT INTO `gangweixinxi` VALUES ('3', '护士', '复兴街27号', '2024-4-10', '16', '3500', '负责病房护理工作，协助医生进行治疗，观察病人病情变化，提供专业护理服务。', '/files/download/67', '005', '九州通医药集团股份有限公司', '017', '13910215489', '2025-03-15 14:22:48', '技术类', '1-3年', '大专', '中级', '护理,医疗,耐心,责任心,急救技能', '0.00');
INSERT INTO `gangweixinxi` VALUES ('4', '程序员', '泰兴路22号', '2024-4-15', '14', '4000', '负责软件开发工作，包括需求分析、代码编写、测试调试等，确保软件质量。', '/files/download/68', '013', '九州通医药集团股份有限公司', '003', '18759640002', '2025-03-15 14:22:48', '技术类', '1-3年', '本科', '中级', 'Java,Python,数据库,算法,团队协作', '0.00');
INSERT INTO `gangweixinxi` VALUES ('5', '教师', '东城路99号', '2024-4-18', '16', '3300', '负责教学工作，制定教学计划，组织课堂教学，评估学生学习效果。', '/files/download/69', '020', '华莱士有限公司', '007', '13052154877', '2025-03-15 14:22:48', '技术类', '1-3年', '本科', '中级', '教学,沟通,课程设计,学生管理,专业知识', '0.00');
INSERT INTO `gangweixinxi` VALUES ('6', '销售员', '方城丽圆11幢201室', '2024-4-7', '55', '2500', '负责产品销售工作，开发客户资源，维护客户关系，完成销售目标。', '/files/download/70', '011', '广州医药有限公司', '002', '13769548711', '2025-03-15 14:22:48', '销售类', '无经验', '高中', '初级', '销售技巧,客户沟通,谈判能力,产品知识,抗压能力', '0.00');
INSERT INTO `gangweixinxi` VALUES ('7', '医生', '解放路73号', '2024-4-7', '65', '3000', '负责医疗诊断工作，制定治疗方案，进行医疗操作，确保医疗安全。', '/files/download/71', '033', '大小姐有限公司', '022', '17505772420', '2025-03-15 14:22:48', '技术类', '3-5年', '本科', '高级', '医疗诊断,临床经验,医学知识,责任心,沟通能力', '0.00');
INSERT INTO `gangweixinxi` VALUES ('8', '导游', '开明路22号', '2024-3-1', '65', '5000', '负责旅游团队接待工作，讲解景点文化，安排行程住宿，提供优质服务。', '/files/download/72', '017', '苍南仪表有限公司', '019', '13623256544', '2025-03-15 14:22:48', '服务类', '1-3年', '大专', '中级', '导游证,旅游知识,语言表达,组织能力,服务意识', '0.00');
INSERT INTO `gangweixinxi` VALUES ('9', '快递员', '上江小区2幢', '2024-4-7', '65', '9000', '负责快递包裹的收派工作，确保包裹安全及时送达，提供优质配送服务。', '/files/download/73', '004', '星河网络有限公司', '004', '13489665487', '2025-03-15 14:22:48', '服务类', '无经验', '高中', '初级', '驾驶技能,路线规划,体力,责任心,服务态度', '0.00');
INSERT INTO `gangweixinxi` VALUES ('10', '美容师', '建兴路138号', '2024-4-10', '65', '4200', '负责美容护理工作，提供专业美容服务，推荐合适的美容产品。', '/files/download/74', '031', '九州通医药集团股份有限公司', '016', '13587835380', '2025-03-15 14:22:48', '技术类', '1-3年', '中专', '中级', '美容技能,皮肤护理,产品知识,沟通能力,服务意识', '0.00');
INSERT INTO `gangweixinxi` VALUES ('11', '主持人', '人民路57号', '2024-4-2', '47', '3800', '负责活动主持工作，控制活动节奏，活跃现场气氛，确保活动顺利进行。', '/files/download/75', '001', '华莱士有限公司', '001', '13186835580', '2025-03-15 14:22:48', '技术类', '1-3年', '大专', '中级', '主持技巧,语言表达,应变能力,形象气质,组织能力', '0.00');
INSERT INTO `gangweixinxi` VALUES ('12', 'Java开发工程师', '科技园区A座', '2024-4-20', '8', '8000', '负责企业级应用开发，使用Spring Boot、MyBatis等框架，参与系统设计和代码评审。', '/files/download/76', '018', '腾讯科技有限公司', '008', '13800138000', '2025-03-15 15:00:00', '技术类', '3-5年', '本科', '高级', 'Java,Spring Boot,MyBatis,MySQL,Redis,微服务', '0.00');
INSERT INTO `gangweixinxi` VALUES ('13', '前端开发工程师', '软件园B区', '2024-4-21', '12', '7500', '负责前端界面开发，使用Vue.js、React等框架，确保用户体验和界面美观。', '/files/download/77', '019', '阿里巴巴集团', '009', '13900139000', '2025-03-15 15:00:00', '技术类', '1-3年', '本科', '中级', 'Vue.js,React,JavaScript,HTML,CSS,响应式设计', '0.00');
INSERT INTO `gangweixinxi` VALUES ('14', '产品经理', '创新大厦C座', '2024-4-22', '5', '12000', '负责产品规划和设计，分析用户需求，制定产品策略，协调开发团队。', '/files/download/78', '020', '字节跳动科技有限公司', '010', '13700137000', '2025-03-15 15:00:00', '管理类', '3-5年', '本科', '高级', '产品设计,需求分析,项目管理,数据分析,用户研究', '0.00');
INSERT INTO `gangweixinxi` VALUES ('15', '财务专员', '金融中心D座', '2024-4-23', '6', '6000', '负责日常财务核算工作，包括凭证录入、报表编制、税务申报等。', '/files/download/79', '021', '中国银行', '011', '13600136000', '2025-03-15 15:00:00', '财务类', '1-3年', '本科', '中级', '财务核算,会计凭证,税务申报,Excel,财务软件', '0.00');
INSERT INTO `gangweixinxi` VALUES ('16', '人力资源专员', '人才大厦E座', '2024-4-24', '4', '5500', '负责招聘、培训、绩效考核等人力资源管理工作，维护员工关系。', '/files/download/80', '022', '华为技术有限公司', '012', '13500135000', '2025-03-15 15:00:00', '行政类', '1-3年', '本科', '中级', '招聘,培训,绩效考核,员工关系,沟通协调', '0.00');
INSERT INTO `gangweixinxi` VALUES ('17', '市场专员', '商务中心F座', '2024-4-25', '8', '6500', '负责市场推广工作，制定营销策略，执行营销活动，分析市场数据。', '/files/download/81', '023', '小米科技有限公司', '013', '13400134000', '2025-03-15 15:00:00', '销售类', '1-3年', '本科', '中级', '市场推广,营销策划,数据分析,品牌管理,活动执行', '0.00');
INSERT INTO `gangweixinxi` VALUES ('18', 'UI设计师', '设计园区G座', '2024-4-26', '6', '7000', '负责用户界面设计，包括网页、移动应用等界面的视觉设计和交互设计。', '/files/download/82', '024', '网易公司', '014', '13300133000', '2025-03-15 15:00:00', '技术类', '1-3年', '本科', '中级', 'UI设计,Photoshop,Sketch,用户体验,视觉设计', '0.00');
INSERT INTO `gangweixinxi` VALUES ('19', '数据分析师', '数据大厦H座', '2024-4-27', '4', '9000', '负责数据分析和挖掘工作，建立数据模型，提供决策支持。', '/files/download/83', '025', '百度公司', '015', '13200132000', '2025-03-15 15:00:00', '技术类', '3-5年', '硕士', '高级', '数据分析,Python,R,SQL,机器学习,统计建模', '0.00');
INSERT INTO `gangweixinxi` VALUES ('20', '运营专员', '运营中心I座', '2024-4-28', '10', '6000', '负责产品运营工作，包括用户运营、内容运营、活动运营等。', '/files/download/84', '026', '美团点评', '016', '13100131000', '2025-03-15 15:00:00', '管理类', '1-3年', '本科', '中级', '用户运营,内容运营,活动运营,数据分析,用户增长', '0.00');
INSERT INTO `gangweixinxi` VALUES ('21', '测试工程师', '测试园区J座', '2024-4-29', '8', '6500', '负责软件测试工作，包括功能测试、性能测试、自动化测试等。', '/files/download/85', '027', '京东集团', '017', '13000130000', '2025-03-15 15:00:00', '技术类', '1-3年', '本科', '中级', '软件测试,自动化测试,性能测试,测试用例,缺陷管理', '0.00');
INSERT INTO `gangweixinxi` VALUES ('22', '客服专员', '客服中心K座', '2024-4-30', '15', '4500', '负责客户服务工作，解答客户咨询，处理客户投诉，维护客户关系。', '/files/download/86', '028', '滴滴出行', '018', '12900129000', '2025-03-15 15:00:00', '服务类', '无经验', '高中', '初级', '客户服务,沟通技巧,问题解决,耐心,服务态度', '0.00');
INSERT INTO `gangweixinxi` VALUES ('23', '行政助理', '行政中心L座', '2024-5-1', '6', '5000', '负责日常行政工作，包括文件管理、会议安排、办公用品采购等。', '/files/download/87', '029', '联想集团', '019', '12800128000', '2025-03-15 15:00:00', '行政类', '无经验', '大专', '初级', '行政管理,文件管理,会议安排,办公软件,协调能力', '0.00');
INSERT INTO `gangweixinxi` VALUES ('24', '法务专员', '法务中心M座', '2024-5-2', '3', '8000', '负责法律事务工作，包括合同审查、法律咨询、风险防控等。', '/files/download/88', '030', '中国平安', '020', '12700127000', '2025-03-15 15:00:00', '管理类', '3-5年', '本科', '高级', '法律知识,合同审查,风险防控,法律咨询,合规管理', '0.00');
INSERT INTO `gangweixinxi` VALUES ('25', '采购专员', '采购中心N座', '2024-5-3', '5', '6000', '负责采购工作，包括供应商管理、采购计划制定、成本控制等。', '/files/download/89', '031', '格力电器', '021', '12600126000', '2025-03-15 15:00:00', '管理类', '1-3年', '本科', '中级', '采购管理,供应商管理,成本控制,谈判技巧,供应链', '0.00');

-- ----------------------------
-- Table structure for `guanliyuan`
-- ----------------------------
DROP TABLE IF EXISTS `guanliyuan`;
CREATE TABLE `guanliyuan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `yonghuming` varchar(50) DEFAULT NULL,
  `mima` varchar(50) DEFAULT NULL,
  `status` varchar(10) DEFAULT '0',
  `level` varchar(10) DEFAULT '管理员',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of guanliyuan
-- ----------------------------
INSERT INTO `guanliyuan` VALUES ('1', 'admin', '21232f297a57a5a743894a0e4a801fc3', '0', '管理员', '2025-03-15 14:22:47');

-- ----------------------------
-- Table structure for `jianlitoudi`
-- ----------------------------
DROP TABLE IF EXISTS `jianlitoudi`;
CREATE TABLE `jianlitoudi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gangweimingcheng` varchar(50) DEFAULT NULL,
  `gongzuoshijian` varchar(50) DEFAULT NULL,
  `qiyehao` varchar(50) DEFAULT NULL,
  `qiyemingcheng` varchar(50) DEFAULT NULL,
  `fuzeren` varchar(50) DEFAULT NULL,
  `yonghuming` varchar(50) DEFAULT NULL,
  `xingming` varchar(50) DEFAULT NULL,
  `shouji` varchar(50) DEFAULT NULL,
  `jianliwenjian` varchar(50) DEFAULT NULL,
  `issh` varchar(10) DEFAULT '待审核',
  `shhf` varchar(200) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of jianlitoudi
-- ----------------------------
INSERT INTO `jianlitoudi` VALUES ('2', '主持人', '2024-4-2', '001', '华莱士有限公司', '001', '001', '陈贵柏', '17706641413', '/files/download/76', '已通过', '面试成功', '2025-03-15 14:52:09');
INSERT INTO `jianlitoudi` VALUES ('3', '护士', '2024-4-10', '005', '九州通医药集团股份有限公司', '017', '001', '陈贵柏', '17706641413', '/files/download/82', '待审核', null, '2025-03-15 16:02:12');
INSERT INTO `jianlitoudi` VALUES ('4', '程序员', '2024-4-15', '013', '九州通医药集团股份有限公司', '003', '001', '陈贵柏', '17706641413', '/files/download/86', '已通过', '面试吧', '2025-03-15 14:09:37');
INSERT INTO `jianlitoudi` VALUES ('6', '程序员', '2024-4-15', '013', '九州通医药集团股份有限公司', '003', '001', '陈贵柏', '17706641413', null, '待审核', null, '2025-03-15 14:39:57');
INSERT INTO `jianlitoudi` VALUES ('7', '程序员', '2024-4-15', '013', '九州通医药集团股份有限公司', '003', 'user2026', '小佳', '17654678654', '/files/download/90', '待审核', null, '2025-08-15 09:38:10');
INSERT INTO `jianlitoudi` VALUES ('8', 'Java开发工程师', '2024-4-20', '018', '腾讯科技有限公司', '008', 'user2026', '小佳', '17635467896', '/files/download/91', '未通过', '不行，你再练练', '2025-08-15 10:57:17');

-- ----------------------------
-- Table structure for `jianlixinxi`
-- ----------------------------
DROP TABLE IF EXISTS `jianlixinxi`;
CREATE TABLE `jianlixinxi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `jianlibianhao` varchar(50) DEFAULT NULL,
  `xingming` varchar(50) DEFAULT NULL,
  `xingbie` varchar(50) DEFAULT NULL,
  `shouji` varchar(50) DEFAULT NULL,
  `zhuanye` varchar(50) DEFAULT NULL,
  `zhaopian` varchar(50) DEFAULT NULL,
  `gerenjianjie` varchar(500) DEFAULT NULL,
  `yonghuming` varchar(50) DEFAULT NULL,
  `wenjian` varchar(50) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of jianlixinxi
-- ----------------------------
INSERT INTO `jianlixinxi` VALUES ('3', '322231305199622', '黄行阳', '0', '13748589658', '文学', '/files/download/62', '没问题', '008', '/files/download/77', '2025-03-15 14:22:49');
INSERT INTO `jianlixinxi` VALUES ('4', '322232617293855', '哈登', '1', '13159863241', '教育学', '/files/download/64', '无', '003', '/files/download/78', '2025-03-15 14:22:49');
INSERT INTO `jianlixinxi` VALUES ('5', '322233694888820', '司宪策', '1', '13623256544', '法学', '/files/download/61', '无', '016', '/files/download/79', '2025-03-15 14:22:49');
INSERT INTO `jianlixinxi` VALUES ('7', '322234342873581', '余少庆', '1', '13587835380', '工学', '/files/download/63', 'abc', '005', '/files/download/80', '2025-03-15 14:22:49');
INSERT INTO `jianlixinxi` VALUES ('11', '322231639697880', '鹿晗', '1', '13910215489', '军事学', '/files/download/65', '没问题', '001', '/files/download/81', '2025-03-15 14:22:49');

-- ----------------------------
-- Table structure for `liuyanban`
-- ----------------------------
DROP TABLE IF EXISTS `liuyanban`;
CREATE TABLE `liuyanban` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `yonghuming` varchar(50) DEFAULT NULL,
  `cheng` varchar(50) DEFAULT NULL,
  `touxiang` varchar(50) DEFAULT NULL,
  `biaoti` varchar(50) DEFAULT NULL,
  `neirong` varchar(500) DEFAULT NULL,
  `huifu` varchar(500) DEFAULT NULL,
  `status` varchar(10) DEFAULT '0',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `parent` int(11) DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of liuyanban
-- ----------------------------
INSERT INTO `liuyanban` VALUES ('35', null, null, null, '啊', null, null, '0', '2025-03-15 10:54:45', '0');
INSERT INTO `liuyanban` VALUES ('36', null, null, null, '啊', null, null, '0', '2025-03-15 10:56:23', '0');
INSERT INTO `liuyanban` VALUES ('37', null, null, null, '啊', null, null, '0', '2025-03-15 10:56:26', '36');
INSERT INTO `liuyanban` VALUES ('38', null, '陈贵柏', null, '啊', null, null, '0', '2025-03-15 10:56:34', '0');
INSERT INTO `liuyanban` VALUES ('39', null, '陈贵柏', null, '啊', null, null, '0', '2025-03-15 10:56:36', '38');
INSERT INTO `liuyanban` VALUES ('40', null, '小佳', null, '12', null, null, '0', '2025-08-15 09:52:32', '0');
INSERT INTO `liuyanban` VALUES ('41', null, '小佳', null, '12', null, null, '0', '2025-08-15 10:22:40', '0');
INSERT INTO `liuyanban` VALUES ('42', null, '小佳', null, '你好', null, null, '0', '2025-08-15 10:22:53', '0');
INSERT INTO `liuyanban` VALUES ('43', null, '小佳', null, '12', null, null, '0', '2025-08-15 10:58:02', '0');

-- ----------------------------
-- Table structure for `pinglun`
-- ----------------------------
DROP TABLE IF EXISTS `pinglun`;
CREATE TABLE `pinglun` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pinglunneirong` varchar(500) DEFAULT NULL,
  `pingfen` varchar(50) DEFAULT NULL,
  `biao` varchar(50) DEFAULT NULL,
  `pinglunren` varchar(50) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `shujuid` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of pinglun
-- ----------------------------
INSERT INTO `pinglun` VALUES ('33', '这个职位好', '5', 'gangweixinxi', '001', '2025-03-15 14:50:01', '11');
INSERT INTO `pinglun` VALUES ('34', '这个职位好', '5', 'gangweixinxi', '001', '2025-03-15 16:02:04', '3');
INSERT INTO `pinglun` VALUES ('35', '这个企业好', '5', 'qiyexinxi', '001', '2025-03-15 16:02:33', '9');
INSERT INTO `pinglun` VALUES ('36', '这个岗位好', '5', 'gangweixinxi', '001', '2025-03-15 14:09:26', '4');
INSERT INTO `pinglun` VALUES ('37', '喜欢这个岗位', '5', 'gangweixinxi', '001', '2025-03-15 14:39:54', '4');
INSERT INTO `pinglun` VALUES ('38', '这是一个好企业', '5', 'qiyexinxi', '001', '2025-03-15 14:40:11', '3');
INSERT INTO `pinglun` VALUES ('39', '这个岗位薪资低，事还多\n', '4', 'gangweixinxi', '001', '2025-08-14 10:31:59', '2');

-- ----------------------------
-- Table structure for `qiyexinxi`
-- ----------------------------
DROP TABLE IF EXISTS `qiyexinxi`;
CREATE TABLE `qiyexinxi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `qiyehao` varchar(50) DEFAULT NULL,
  `mima` varchar(50) DEFAULT NULL,
  `qiyemingcheng` varchar(50) DEFAULT NULL,
  `qiyedizhi` varchar(50) DEFAULT NULL,
  `qiyezhaopian` varchar(50) DEFAULT NULL,
  `fuzeren` varchar(50) DEFAULT NULL,
  `lianxidianhua` varchar(50) DEFAULT NULL,
  `qiyejianjie` varchar(500) DEFAULT NULL,
  `level` varchar(10) DEFAULT '企业',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of qiyexinxi
-- ----------------------------
INSERT INTO `qiyexinxi` VALUES ('2', '005', 'dc5c7986daef50c1e02ab09b442ee34f', '华莱士有限公司', '龙翔路11号', '/files/download/58', '009', '13159863241', '无', '企业', '2025-03-15 14:22:48');
INSERT INTO `qiyexinxi` VALUES ('3', '009', 'dc5c7986daef50c1e02ab09b442ee34f', '苍南仪表有限公司', '泰兴路22号', '/files/download/57', '019', '13769548711', '暂无', '企业', '2025-03-15 14:22:48');
INSERT INTO `qiyexinxi` VALUES ('9', '011', 'dc5c7986daef50c1e02ab09b442ee34f', '华莱士有限公司', '开明路22号', '/files/download/56', '008', '13910215489', 'abc', '企业', '2025-03-15 14:22:48');
INSERT INTO `qiyexinxi` VALUES ('10', '003', 'dc5c7986daef50c1e02ab09b442ee34f', '上海市医药股份有限公司', '人民路57号', '/files/download/59', '013', '13748589658', '无', '企业', '2025-03-15 14:22:48');
INSERT INTO `qiyexinxi` VALUES ('11', '001', 'dc5c7986daef50c1e02ab09b442ee34f', '上海市医药股份有限公司', '方城丽圆11幢201室', '/files/download/60', '001', '17505772420', '无', '企业', '2025-03-15 14:22:48');
INSERT INTO `qiyexinxi` VALUES ('12', '018', 'dc5c7986daef50c1e02ab09b442ee34f', '腾讯科技有限公司', '科技园区A座', null, '008', '13800138000', '腾讯科技有限公司', '企业', '2025-08-15 11:24:18');

-- ----------------------------
-- Table structure for `xiaoxitongzhi`
-- ----------------------------
DROP TABLE IF EXISTS `xiaoxitongzhi`;
CREATE TABLE `xiaoxitongzhi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gangweimingcheng` varchar(50) DEFAULT NULL,
  `yonghuming` varchar(50) DEFAULT NULL,
  `xingming` varchar(50) DEFAULT NULL,
  `biaoti` varchar(50) DEFAULT NULL,
  `neirong` varchar(500) DEFAULT NULL,
  `tongzhishijian` datetime DEFAULT NULL,
  `qiyehao` varchar(50) DEFAULT NULL,
  `fuzeren` varchar(50) DEFAULT NULL,
  `lianxidianhua` varchar(50) DEFAULT NULL,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `isRead` tinyint(1) DEFAULT '0' COMMENT '是否已读：0-未读，1-已读',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of xiaoxitongzhi
-- ----------------------------
INSERT INTO `xiaoxitongzhi` VALUES ('2', '主持人', '001', '陈贵柏', '入职通知', '恭喜你面试通过，请下周一携带相关证件来我司报道', '2025-03-15 03:54:50', '001', '001', '17505772420', '2025-03-15 15:54:55', '0');
INSERT INTO `xiaoxitongzhi` VALUES ('3', 'Java开发工程师', 'user2026', '小佳', '失败', '您的简历与我们的工作要求不符合', '2025-08-15 08:00:00', '018', '008', '13800138000', '2025-08-15 11:28:09', '1');

-- ----------------------------
-- Table structure for `xinwentongzhi`
-- ----------------------------
DROP TABLE IF EXISTS `xinwentongzhi`;
CREATE TABLE `xinwentongzhi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `biaoti` varchar(50) DEFAULT NULL,
  `leibie` varchar(50) DEFAULT NULL,
  `neirong` longtext,
  `dianjilv` varchar(50) DEFAULT NULL,
  `dianzan_d` int(11) DEFAULT '0',
  `dianzan_c` int(11) DEFAULT '0',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of xinwentongzhi
-- ----------------------------
INSERT INTO `xinwentongzhi` VALUES ('17', '2024年求职市场新趋势分析', '就业指导', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>2024年求职市场新趋势分析</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">随着数字化转型的加速推进，2024年求职市场呈现出新的特点。根据最新调研数据显示，技术类岗位需求持续增长，特别是人工智能、大数据分析、云计算等新兴技术领域的人才缺口较大。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">同时，传统行业也在积极拥抱数字化变革，对具备跨界技能的人才需求旺盛。建议求职者关注行业发展趋势，持续提升专业技能，增强市场竞争力。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">在求职过程中，要注重个人品牌建设，完善简历内容，突出核心技能和项目经验。积极参加行业交流活动，拓展人脉网络，提高求职成功率。</p>', '92', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('18', '远程办公时代的求职新策略', '就业指导', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>远程办公时代的求职新策略</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">后疫情时代，远程办公已成为新常态，这对求职者提出了新的要求。企业越来越重视员工的自主学习能力、时间管理能力和沟通协作能力。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">在求职准备方面，建议重点展示以下能力：1）数字化工具使用能力，如各类办公软件、项目管理工具；2）远程沟通协作能力，包括视频会议、在线文档协作等；3）自我驱动能力，能够独立完成工作任务。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">同时，要关注远程办公岗位的特殊要求，如稳定的网络环境、合适的工作空间等，在面试中主动展示这些条件。</p>', '34', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('19', '应届毕业生求职指南', '就业指导', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>应届毕业生求职指南</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">对于即将毕业的大学生来说，求职是一个全新的挑战。首先要明确职业规划，了解自己的兴趣、能力和价值观，选择适合的职业方向。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">在简历制作方面，要突出实习经历、项目经验、获奖情况等亮点。如果没有相关工作经验，可以重点展示课程项目、社团活动、志愿服务等经历，体现个人能力和素质。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">面试准备要充分，了解目标公司的企业文化、业务模式、发展前景等信息。练习自我介绍，准备常见问题的答案，提高面试表现。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">最后，要保持积极心态，求职过程中遇到挫折是正常的，要总结经验教训，不断调整策略，最终找到理想的工作。</p>', '10', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('20', '跨行业求职成功案例分享', '就业指导', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>跨行业求职成功案例分享</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">在当今快速变化的就业市场中，跨行业求职已成为越来越多人的选择。本文分享几个成功的跨行业求职案例，为有意向的求职者提供参考。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">案例一：从传统制造业转向互联网产品经理。这位求职者通过自学产品设计工具、参加产品经理培训课程、积累相关项目经验，最终成功转型。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">案例二：从教育行业转向金融科技。通过考取相关资格证书、参加行业交流活动、建立人脉网络，实现了职业转型。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">跨行业求职的关键在于：1）明确目标行业和岗位要求；2）系统学习相关知识和技能；3）积累实际项目经验；4）建立行业人脉网络；5）保持持续学习的心态。</p>', '28', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('21', '求职面试技巧全攻略', '就业指导', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>求职面试技巧全攻略</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">面试是求职过程中的关键环节，掌握一定的面试技巧能够大大提高成功率。以下是面试各阶段的注意事项：</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>面试前准备：</strong>1）了解公司背景、业务模式、企业文化；2）研究岗位要求，准备相关案例；3）练习自我介绍，准备常见问题答案；4）准备合适的着装，提前到达面试地点。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>面试中表现：</strong>1）保持自信、积极的态度；2）认真倾听问题，准确理解要求；3）用STAR法则回答问题（情境、任务、行动、结果）；4）主动提问，展示对公司的兴趣。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>面试后跟进：</strong>1）及时发送感谢邮件；2）总结面试表现，找出改进点；3）保持耐心，等待结果通知。</p>', '74', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('22', '数字经济时代的人才创业机遇', '创新创业', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>数字经济时代的人才创业机遇</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">在数字经济快速发展的今天，人才创业面临着前所未有的机遇。随着人工智能、大数据、云计算等技术的普及，传统行业正在经历数字化转型，为创业者提供了广阔的市场空间。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">对于有创业想法的人才来说，可以考虑以下方向：1）为企业提供数字化转型服务，如软件开发、数据分析、流程优化等；2）开发面向特定行业的SaaS产品，解决行业痛点；3）利用新技术改造传统服务模式，提升服务效率和质量。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">创业过程中要注意：1）深入调研市场需求，确保产品有市场；2）组建互补的团队，弥补个人能力不足；3）控制成本，合理分配资源；4）持续学习，适应市场变化。</p>', '7', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('23', '灵活就业：新时代的创业选择', '创新创业', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>灵活就业：新时代的创业选择</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">随着互联网技术的发展，灵活就业已成为越来越多人的选择。这种新型就业模式为人才创业提供了新的思路和机会。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">灵活就业的主要形式包括：1）自由职业者，如设计师、程序员、翻译等；2）平台经济从业者，如网约车司机、外卖骑手、网络主播等；3）微创业者，如开设网店、提供专业服务等。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">选择灵活就业的优势：1）时间自由，可以兼顾工作和生活；2）收入潜力大，多劳多得；3）可以积累多种技能和经验；4）为未来创业打下基础。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">需要注意的是，灵活就业也面临一些挑战，如收入不稳定、缺乏社会保障等，需要提前做好规划和准备。</p>', '64', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('24', '人才服务行业的创新模式探索', '创新创业', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>人才服务行业的创新模式探索</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">人才服务行业正在经历深刻变革，传统的招聘模式已经无法满足新时代的需求。创业者可以关注以下几个创新方向：</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">1）AI驱动的智能招聘：利用人工智能技术，提高简历筛选、人才匹配的效率，降低招聘成本。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">2）垂直领域专业服务：针对特定行业或岗位，提供专业的人才服务，如技术人才猎头、高管招聘等。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">3）人才培训与发展：结合企业需求，提供定制化的人才培训服务，帮助人才提升技能，满足岗位要求。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">4）灵活用工平台：为企业提供灵活用工解决方案，如临时工、兼职人员、项目制用工等。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">这些创新模式不仅能够解决行业痛点，也为创业者提供了新的商业机会。</p>', '67', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('25', '从打工者到创业者的成功转型', '创新创业', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>从打工者到创业者的成功转型</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">许多成功的创业者都是从打工者开始的，他们在工作中积累了丰富的经验和人脉，为创业奠定了坚实的基础。以下是几个成功转型的案例：</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">案例一：某IT工程师在工作期间，发现企业人才招聘存在效率低下的问题，于是开发了一套智能招聘系统，最终创立了自己的公司。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">案例二：某HR经理在工作中积累了丰富的招聘经验，发现中小企业缺乏专业的招聘服务，于是创办了专业的人才服务公司。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">从打工者到创业者的成功要素：1）在工作中积累专业知识和技能；2）建立广泛的人脉网络；3）发现市场机会和痛点；4）具备创业精神和风险承受能力；5）制定合理的创业计划和策略。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">创业不是一蹴而就的，需要充分的准备和持续的努力。</p>', '30', '0', '0', '2025-03-15 14:22:48');
INSERT INTO `xinwentongzhi` VALUES ('26', '人才创业的政策支持与资源对接', '创新创业', '<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\"><strong>人才创业的政策支持与资源对接</strong></p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">为了鼓励人才创业，各级政府出台了一系列支持政策，为创业者提供了良好的发展环境。创业者要充分利用这些政策资源，降低创业成本，提高成功率。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">主要支持政策包括：1）创业补贴和贷款支持，如创业担保贷款、创业补贴等；2）税收优惠政策，如小微企业税收减免、研发费用加计扣除等；3）场地支持，如创业孵化器、众创空间等；4）培训服务，如创业培训、技能培训等。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">除了政策支持，创业者还可以寻求以下资源：1）创业导师指导，学习成功经验；2）投资机构对接，获得资金支持；3）行业组织加入，拓展人脉网络；4）媒体宣传推广，提高品牌知名度。</p>\r\n<p style=\"font-size:14px;color:#333333;font-family:宋体, Arial;\">建议创业者关注政策动态，主动对接各类资源，为自己的创业之路保驾护航。</p>', '69', '0', '0', '2025-03-15 14:22:48');

-- ----------------------------
-- Table structure for `yonghupianhao`
-- ----------------------------
DROP TABLE IF EXISTS `yonghupianhao`;
CREATE TABLE `yonghupianhao` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `yonghuming` varchar(50) DEFAULT NULL COMMENT '用户名',
  `gangweileibie` varchar(50) DEFAULT NULL COMMENT '岗位类别',
  `xinzi_min` decimal(10,2) DEFAULT NULL COMMENT '期望最低薪资',
  `xinzi_max` decimal(10,2) DEFAULT NULL COMMENT '期望最高薪资',
  `gongzuodidian` varchar(100) DEFAULT NULL COMMENT '期望工作地点',
  `jingyan` varchar(50) DEFAULT NULL COMMENT '经验要求',
  `xueli` varchar(50) DEFAULT NULL COMMENT '学历要求',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user` (`yonghuming`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=gb2312 COMMENT='用户偏好表';

-- ----------------------------
-- Records of yonghupianhao
-- ----------------------------
INSERT INTO `yonghupianhao` VALUES ('1', '001', 'Java开发工程师', '3000.00', '6000.00', '上海', '', '', '2025-08-14 15:41:42');
INSERT INTO `yonghupianhao` VALUES ('2', 'user2026', 'Java开发工程师', '5000.00', '12000.00', '上海', '', '本科', '2025-08-15 10:24:28');

-- ----------------------------
-- Table structure for `yonghuxinxi`
-- ----------------------------
DROP TABLE IF EXISTS `yonghuxinxi`;
CREATE TABLE `yonghuxinxi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `yonghuming` varchar(50) DEFAULT NULL,
  `xingming` varchar(50) DEFAULT NULL,
  `xingbie` varchar(50) DEFAULT NULL,
  `mima` varchar(50) DEFAULT NULL,
  `shouji` varchar(50) DEFAULT NULL,
  `shenfenzheng` varchar(50) DEFAULT NULL,
  `touxiang` varchar(50) DEFAULT NULL,
  `beizhu` varchar(50) DEFAULT NULL,
  `level` varchar(10) DEFAULT '用户',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=gb2312;

-- ----------------------------
-- Records of yonghuxinxi
-- ----------------------------
INSERT INTO `yonghuxinxi` VALUES ('2', '017', '何永康', '0', 'dc5c7986daef50c1e02ab09b442ee34f', '17505772420', '330327198501020300', '/files/download/51', '没问题', '用户', '2025-03-15 14:22:48');
INSERT INTO `yonghuxinxi` VALUES ('3', '004', '滕少华', '0', 'dc5c7986daef50c1e02ab09b442ee34f', '13623256544', '33032719900723568X', '/files/download/54', 'abc', '用户', '2025-03-15 14:22:48');
INSERT INTO `yonghuxinxi` VALUES ('6', '007', '赵姿吟', '1', 'dc5c7986daef50c1e02ab09b442ee34f', '13184865998', '330327198708070789', '/files/download/53', 'ok', '用户', '2025-03-15 14:22:48');
INSERT INTO `yonghuxinxi` VALUES ('8', '009', '伍兆斌', '0', 'dc5c7986daef50c1e02ab09b442ee34f', '13025896548', '330327185403060589', '/files/download/52', '没问题', '用户', '2025-03-15 14:22:48');
INSERT INTO `yonghuxinxi` VALUES ('11', '001', '陈贵柏', '1', 'dc5c7986daef50c1e02ab09b442ee34f', '17706641413', '330327198811020456', '/files/download/55', '暂无', '用户', '2025-03-15 14:22:48');
INSERT INTO `yonghuxinxi` VALUES ('12', 'user2026', '小佳', '0', '4cf0a8f03e8432926569071ee315d0da', '17635467896', '', null, '1', '用户', '2025-08-15 09:36:58');
