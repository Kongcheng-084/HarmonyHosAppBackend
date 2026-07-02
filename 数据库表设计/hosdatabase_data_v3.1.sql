/*
 Navicat Premium Data Transfer

 Source Server         : HospitalDatabase
 Source Server Type    : MySQL
 Source Server Version : 80043
 Source Host           : localhost:3306
 Source Schema         : hosdatabase

 Target Server Type    : MySQL
 Target Server Version : 80043
 File Encoding         : 65001

 Date: 30/05/2026 09:34:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for appointment
-- ----------------------------
DROP TABLE IF EXISTS `appointment`;
CREATE TABLE `appointment`  (
  `appointment_id` int NOT NULL AUTO_INCREMENT COMMENT '预约ID',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `user_id` int NULL DEFAULT NULL COMMENT '预约用户ID',
  `patient_id` int NULL DEFAULT NULL COMMENT '就诊人ID',
  `dept_id` int NULL DEFAULT NULL COMMENT '预约科室ID',
  `appointment_type` int NULL DEFAULT NULL COMMENT '预约类型 1:普通号 2:专家号',
  `doctor_id` int NULL DEFAULT NULL COMMENT '预约医生ID',
  `visit_time` datetime NULL DEFAULT NULL COMMENT '就诊时间',
  `status` int NULL DEFAULT 1 COMMENT '预约状态 1:预约中 2:已取消 3:已报到 4:已完成',
  `schedule_id` int NULL DEFAULT NULL COMMENT '预约时间段ID(关联动态排班表)',
  `appointment_no` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '预约号',
  PRIMARY KEY (`appointment_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  INDEX `patient_id`(`patient_id` ASC) USING BTREE,
  INDEX `dept_id`(`dept_id` ASC) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  INDEX `schedule_id`(`schedule_id` ASC) USING BTREE,
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`patient_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `appointment_ibfk_3` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `appointment_ibfk_4` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `appointment_ibfk_5` FOREIGN KEY (`schedule_id`) REFERENCES `schedule_instance` (`instance_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '预约记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appointment
-- ----------------------------
INSERT INTO `appointment` VALUES (1, '2026-05-15 09:30:00', 1, 1, 1, 2, 1, '2026-05-18 08:00:00', 4, 1, '001');
INSERT INTO `appointment` VALUES (2, '2026-05-16 10:00:00', 1, 2, 10, 1, 10, '2026-05-18 08:00:00', 4, 10, '002');
INSERT INTO `appointment` VALUES (3, '2026-05-16 11:20:00', 2, 3, 6, 2, 6, '2026-05-19 08:00:00', 4, 13, '003');
INSERT INTO `appointment` VALUES (4, '2026-05-14 14:00:00', 2, 4, 14, 1, 12, '2026-05-19 14:00:00', 2, 18, '004');
INSERT INTO `appointment` VALUES (5, '2026-05-16 16:30:00', 3, 5, 3, 1, 14, '2026-05-19 08:00:00', 4, 16, '005');
INSERT INTO `appointment` VALUES (6, '2026-05-17 08:00:00', 4, 6, 8, 2, 8, '2026-05-18 08:00:00', 4, 5, '006');
INSERT INTO `appointment` VALUES (7, '2026-05-10 10:00:00', 4, 6, 12, 2, 11, '2026-05-18 08:00:00', 4, 6, '007');
INSERT INTO `appointment` VALUES (8, '2026-05-17 14:00:00', 5, 7, 15, 1, 13, '2026-05-18 08:00:00', 4, 7, '008');
INSERT INTO `appointment` VALUES (9, '2026-05-16 08:00:00', 1, 1, 2, 1, 3, '2026-05-18 08:00:00', 3, 2, '009');
INSERT INTO `appointment` VALUES (10, '2026-05-17 09:00:00', 3, 5, 4, 2, 15, '2026-05-18 08:00:00', 4, 9, '010');
INSERT INTO `appointment` VALUES (11, '2026-05-17 11:00:00', 2, 3, 1, 2, 2, '2026-05-19 08:00:00', 4, 11, '011');
INSERT INTO `appointment` VALUES (12, '2026-05-17 15:00:00', 5, 7, 6, 2, 7, '2026-05-20 08:00:00', 4, 24, '012');
INSERT INTO `appointment` VALUES (13, '2026-05-17 16:00:00', 1, 1, 5, 2, 5, '2026-05-20 08:00:00', 4, 22, '013');
INSERT INTO `appointment` VALUES (14, '2026-05-13 10:00:00', 4, 6, 9, 2, 9, '2026-05-22 08:00:00', 2, 42, '014');
INSERT INTO `appointment` VALUES (15, '2026-05-17 18:00:00', 3, 5, 1, 2, 1, '2026-05-20 14:00:00', 4, 20, '015');
INSERT INTO `appointment` VALUES (16, '2026-05-29 18:08:17', 1, 1, 2, 2, 3, '2026-06-01 08:00:00', 1, 84, '016');
INSERT INTO `appointment` VALUES (17, '2026-05-29 18:08:31', 1, 2, 3, 2, 14, '2026-06-04 08:00:00', 1, 119, '017');

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `dept_id` int NOT NULL AUTO_INCREMENT COMMENT '科室ID',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '科室名称',
  `dept_code` char(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '科室编号',
  `category_id` int NULL DEFAULT NULL COMMENT '所属科室分类ID',
  `sort_index` int NULL DEFAULT 0 COMMENT '排序索引',
  `deleted` int NULL DEFAULT 0 COMMENT '删除标志 0:未删除 1:已删除',
  PRIMARY KEY (`dept_id`) USING BTREE,
  INDEX `category_id`(`category_id` ASC) USING BTREE,
  CONSTRAINT `department_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `dept_category` (`category_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '科室表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of department
-- ----------------------------
INSERT INTO `department` VALUES (1, '心血管内科', 'NK001', 1, 1, 0);
INSERT INTO `department` VALUES (2, '呼吸内科', 'NK002', 1, 2, 0);
INSERT INTO `department` VALUES (3, '消化内科', 'NK003', 1, 3, 0);
INSERT INTO `department` VALUES (4, '神经内科', 'NK004', 1, 4, 0);
INSERT INTO `department` VALUES (5, '普通外科', 'WK001', 2, 1, 0);
INSERT INTO `department` VALUES (6, '骨科', 'WK002', 2, 2, 0);
INSERT INTO `department` VALUES (7, '泌尿外科', 'WK003', 2, 3, 0);
INSERT INTO `department` VALUES (8, '产科', 'FCK01', 3, 1, 0);
INSERT INTO `department` VALUES (9, '妇科', 'FCK02', 3, 2, 0);
INSERT INTO `department` VALUES (10, '儿内科', 'EK001', 4, 1, 0);
INSERT INTO `department` VALUES (11, '儿外科', 'EK002', 4, 2, 0);
INSERT INTO `department` VALUES (12, '眼科', 'YGK01', 5, 1, 0);
INSERT INTO `department` VALUES (13, '耳鼻喉科', 'YGK02', 5, 2, 0);
INSERT INTO `department` VALUES (14, '口腔科', 'YGK03', 5, 3, 0);
INSERT INTO `department` VALUES (15, '中医内科', 'ZYK01', 6, 1, 0);
INSERT INTO `department` VALUES (16, '针灸推拿科', 'ZYK02', 6, 2, 0);
INSERT INTO `department` VALUES (17, '皮肤科', 'PFK01', 7, 1, 0);
INSERT INTO `department` VALUES (18, '急诊科', 'JZK01', 8, 1, 0);

-- ----------------------------
-- Table structure for dept_category
-- ----------------------------
DROP TABLE IF EXISTS `dept_category`;
CREATE TABLE `dept_category`  (
  `category_id` int NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `category_name` char(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `is_delete` int NULL DEFAULT NULL COMMENT '0:未删除/1：已删除',
  `sort_order` int NOT NULL COMMENT '排序索引',
  PRIMARY KEY (`category_id`) USING BTREE,
  UNIQUE INDEX `category_name`(`category_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '科室分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dept_category
-- ----------------------------
INSERT INTO `dept_category` VALUES (1, '内科', 0, 1);
INSERT INTO `dept_category` VALUES (2, '外科', 0, 2);
INSERT INTO `dept_category` VALUES (3, '妇产科', 0, 3);
INSERT INTO `dept_category` VALUES (4, '儿科', 0, 4);
INSERT INTO `dept_category` VALUES (5, '耳鼻喉科', 0, 5);
INSERT INTO `dept_category` VALUES (6, '中医科', 0, 6);
INSERT INTO `dept_category` VALUES (7, '皮肤科', 0, 7);
INSERT INTO `dept_category` VALUES (8, '急诊科', 0, 8);
INSERT INTO `dept_category` VALUES (9, '牙科', 0, 9);
INSERT INTO `dept_category` VALUES (10, '眼科', 0, 10);

-- ----------------------------
-- Table structure for doctor
-- ----------------------------
DROP TABLE IF EXISTS `doctor`;
CREATE TABLE `doctor`  (
  `doctor_id` int NOT NULL AUTO_INCREMENT COMMENT '医生ID',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `work_no` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '工号',
  `gender` int NOT NULL COMMENT '性别 1:男 2:女',
  `dept_id` int NULL DEFAULT NULL COMMENT '所属科室ID',
  `id_card` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号码',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `native_place` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '籍贯',
  `political_status` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '政治面貌',
  `education` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '学历',
  `title_level` int NULL DEFAULT NULL COMMENT '职称等级 1:医师 2:主治医师 3:副主任医生 4:主任医生',
  `resume` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '个人履历',
  `hire_date` datetime NULL DEFAULT NULL COMMENT '入职时间',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '家庭住址',
  PRIMARY KEY (`doctor_id`) USING BTREE,
  UNIQUE INDEX `work_no`(`work_no` ASC) USING BTREE,
  INDEX `dept_id`(`dept_id` ASC) USING BTREE,
  CONSTRAINT `doctor_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doctor
-- ----------------------------
INSERT INTO `doctor` VALUES (1, '张伟', 'D001', 1, 1, '110101198001011234', '13800001001', 'zhangwei@hospital.com', NULL, '中共党员', '博士', 4, '擅长冠心病、高血压、心力衰竭等心血管疾病诊治，发表SCI论文20余篇', '2005-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (2, '李芳', 'D002', 2, 1, '110101198505152345', '13800001002', 'lifang@hospital.com', NULL, '中共党员', '硕士', 3, '从事心血管临床工作15年，擅长心律失常、心脏瓣膜病诊治', '2010-07-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (3, '王磊', 'D003', 1, 2, '110101198203123456', '13800001003', 'wanglei@hospital.com', NULL, '中共党员', '博士', 3, '擅长慢性阻塞性肺疾病、哮喘、肺部感染等呼吸系统疾病诊治', '2012-09-01 00:00:00', '北京市西城区');
INSERT INTO `doctor` VALUES (4, '陈明宇', 'D004', 2, 2, '110101199001234567', '13800001004', 'zhaomin@hospital.com', NULL, '群众', '硕士', 2, '擅长肺炎、支气管炎、间质性肺病诊治，参与多项国家级课题研究', '2018-07-01 00:00:00', '北京市东城区');
INSERT INTO `doctor` VALUES (5, '刘强', 'D005', 1, 5, '110101197806145678', '13800001005', 'liuqiang@hospital.com', NULL, '中共党员', '博士', 4, '擅长肝胆胃肠外科微创手术，腹腔镜手术经验丰富', '2003-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (6, '陈静', 'D006', 2, 6, '110101198508256789', '13800001006', 'chenjing@hospital.com', NULL, '中共党员', '硕士', 3, '擅长关节置换、运动损伤、脊柱外科诊治', '2011-07-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (7, '孙涛', 'D007', 1, 6, '110101198302167890', '13800001007', 'suntao@hospital.com', NULL, '民盟党员', '博士', 4, '擅长复杂骨折复位内固定、人工关节置换、脊柱侧弯矫形', '2008-09-01 00:00:00', '北京市丰台区');
INSERT INTO `doctor` VALUES (8, '周丽', 'D008', 2, 8, '110101198706078901', '13800001008', 'zhouli@hospital.com', NULL, '中共党员', '硕士', 3, '擅长高危妊娠管理、产科危急重症抢救、胎儿医学', '2014-07-01 00:00:00', '北京市西城区');
INSERT INTO `doctor` VALUES (9, '吴娜', 'D009', 2, 9, '110101198401189012', '13800001009', 'wuna@hospital.com', NULL, '中共党员', '博士', 4, '擅长妇科肿瘤、子宫内膜异位症、盆底功能障碍诊治', '2009-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (10, '沈隆旭', 'D010', 1, 10, '110101199102090123', '13800001010', 'zhengkai@hospital.com', NULL, '群众', '硕士', 2, '擅长小儿呼吸系统、消化系统常见病诊治', '2019-07-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (11, '黄艳', 'D011', 2, 12, '110101198005101234', '13800001011', 'huangyan@hospital.com', NULL, '中共党员', '博士', 4, '擅长白内障超声乳化、青光眼、视网膜脱落等眼科疾病诊治', '2005-07-01 00:00:00', '北京市东城区');
INSERT INTO `doctor` VALUES (12, '林浩', 'D012', 1, 14, '110101198809212345', '13800001012', 'linhaohospital.com', NULL, '群众', '硕士', 2, '擅长口腔正畸、种植牙、牙周病诊治', '2016-07-01 00:00:00', '北京市西城区');
INSERT INTO `doctor` VALUES (13, '何梅', 'D013', 2, 15, '110101198206123456', '13800001013', 'hemei@hospital.com', NULL, '中共党员', '博士', 3, '擅长中医内科脾胃病、肝胆病、心血管疾病的辨证论治', '2010-09-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (14, '许光明', 'D014', 1, 3, '110101197908034567', '13800001014', 'xuguangming@hospital.com', NULL, '中共党员', '硕士', 3, '擅长消化性溃疡、慢性胃炎、肝硬化等消化系统疾病诊治', '2006-07-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (15, '马超', 'D015', 1, 4, '110101198605145678', '13800001015', 'machao@hospital.com', NULL, '群众', '博士', 2, '擅长脑血管疾病、帕金森病、癫痫等神经系统疾病诊治', '2017-07-01 00:00:00', '北京市丰台区');
INSERT INTO `doctor` VALUES (16, '梅阳', 'D016', 2, 3, '110101198404161016', '13800001016', 'guming@hospital.com', '江苏', '中共党员', '博士', 4, '擅长胃肠疾病、消化道出血、幽门螺杆菌相关疾病诊治，熟悉胃肠镜检查与内镜下治疗。', '2011-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (17, '罗倩', 'D017', 2, 4, '110101198706171017', '13800001017', 'luoqian@hospital.com', '四川', '群众', '硕士', 2, '擅长头痛、眩晕、脑血管病后康复管理，对神经内科常见病有丰富临床经验。', '2015-08-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (18, '潘杰', 'D018', 1, 7, '110101198205181018', '13800001018', 'panjie@hospital.com', '浙江', '中共党员', '博士', 4, '擅长泌尿系结石、前列腺疾病、泌尿系统肿瘤的微创诊疗。', '2006-07-01 00:00:00', '北京市丰台区');
INSERT INTO `doctor` VALUES (19, '曹颖', 'D019', 2, 11, '110101199003191019', '13800001019', 'caoying@hospital.com', '安徽', '群众', '硕士', 2, '擅长小儿疝气、阑尾炎、体表肿物等儿童外科常见病诊治。', '2018-07-01 00:00:00', '北京市西城区');
INSERT INTO `doctor` VALUES (20, '邓辉', 'D020', 1, 13, '110101198111201020', '13800001020', 'denghui@hospital.com', '湖北', '中共党员', '硕士', 3, '擅长鼻窦炎、中耳炎、咽喉疾病及耳鼻喉内镜诊疗。', '2010-09-01 00:00:00', '北京市东城区');
INSERT INTO `doctor` VALUES (21, '沈怡', 'D021', 2, 16, '110101198809211021', '13800001021', 'shenyi@hospital.com', '福建', '民盟党员', '硕士', 2, '擅长颈肩腰腿痛、面瘫、失眠等疾病的针灸推拿综合治疗。', '2016-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (22, '袁博', 'D022', 1, 17, '110101198512221022', '13800001022', 'yuanbo@hospital.com', '辽宁', '群众', '博士', 3, '擅长湿疹、银屑病、痤疮、过敏性皮肤病等皮肤科常见病诊治。', '2012-07-01 00:00:00', '北京市海淀区');
INSERT INTO `doctor` VALUES (23, '程雪', 'D023', 2, 18, '110101199104231023', '13800001023', 'chengxue@hospital.com', '吉林', '中共党员', '硕士', 2, '擅长急诊内科常见急危重症初步诊治，熟悉急性胸痛、发热、创伤处理流程。', '2019-07-01 00:00:00', '北京市通州区');
INSERT INTO `doctor` VALUES (24, '韩旭', 'D024', 1, 5, '110101198307241024', '13800001024', 'hanxu@hospital.com', '山东', '中共党员', '博士', 4, '擅长甲状腺、乳腺、胃肠外科疾病诊治及腹腔镜微创手术。', '2007-07-01 00:00:00', '北京市朝阳区');
INSERT INTO `doctor` VALUES (25, '蒋琳', 'D025', 2, 8, '110101198910251025', '13800001025', 'jianglin@hospital.com', '河南', '群众', '硕士', 3, '擅长围产期保健、高危妊娠筛查及产科常见并发症处理。', '2014-07-01 00:00:00', '北京市西城区');
INSERT INTO `doctor` VALUES (26, '许然', 'D026', 1, 12, '110101198606261026', '13800001026', 'xuran@hospital.com', '河北', '中共党员', '博士', 3, '擅长干眼症、角膜病、白内障及眼底常见病诊治。', '2013-07-01 00:00:00', '北京市东城区');
INSERT INTO `doctor` VALUES (27, '谭静', 'D027', 2, 15, '110101198902271027', '13800001027', 'tanjing@hospital.com', '湖南', '群众', '硕士', 2, '擅长慢性胃炎、失眠、月经不调、亚健康状态的中医辨证调理。', '2017-07-01 00:00:00', '北京市海淀区');

-- ----------------------------
-- Table structure for patient
-- ----------------------------
DROP TABLE IF EXISTS `patient`;
CREATE TABLE `patient`  (
  `patient_id` int NOT NULL AUTO_INCREMENT COMMENT '就诊人ID',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `gender` int NOT NULL COMMENT '性别 1:男 2:女',
  `id_card` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `user_id` int NULL DEFAULT NULL COMMENT '所属用户ID',
  PRIMARY KEY (`patient_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `patient_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '就诊人表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of patient
-- ----------------------------
INSERT INTO `patient` VALUES (1, '张三', 1, '110101199001011111', '13900001001', 1);
INSERT INTO `patient` VALUES (2, '张小明', 1, '110101201501011111', '13900001001', 1);
INSERT INTO `patient` VALUES (3, '李四', 2, '110101199202022222', '13900001002', 2);
INSERT INTO `patient` VALUES (4, '李小花', 2, '110101201803032222', '13900001002', 2);
INSERT INTO `patient` VALUES (5, '王大强', 1, '110101196001013333', '13900001003', 3);
INSERT INTO `patient` VALUES (6, '赵六', 2, '110101199504044444', '13900001004', 4);
INSERT INTO `patient` VALUES (7, '孙小七', 1, '110101199105055555', '13900001005', 5);
INSERT INTO `patient` VALUES (8, '张三', 1, '110101199001011111', '13900001001', 1);
INSERT INTO `patient` VALUES (9, '张三', 1, '110101199001011111', '13900001001', 1);

-- ----------------------------
-- Table structure for schedule_instance
-- ----------------------------
DROP TABLE IF EXISTS `schedule_instance`;
CREATE TABLE `schedule_instance`  (
  `instance_id` int NOT NULL AUTO_INCREMENT COMMENT '实际排班ID',
  `dept_id` int NULL DEFAULT NULL COMMENT '科室ID',
  `doctor_id` int NULL DEFAULT NULL COMMENT '医生ID',
  `time_period` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间段 如10:00-11:30',
  `ampm` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上午/下午',
  `schedule_date` datetime NOT NULL COMMENT '日期',
  `total_count` int NOT NULL COMMENT '总号数',
  `remain_count` int NOT NULL COMMENT '剩余号数',
  `deleted` int NULL DEFAULT 0 COMMENT '删除标志 0:未删除 1:已删除',
  PRIMARY KEY (`instance_id`) USING BTREE,
  INDEX `dept_id`(`dept_id` ASC) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  CONSTRAINT `schedule_instance_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `schedule_instance_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '动态排班表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of schedule_instance
-- ----------------------------
INSERT INTO `schedule_instance` VALUES (1, 1, 1, '08:00-11:30', '上午', '2026-05-18 00:00:00', 30, 18, 0);
INSERT INTO `schedule_instance` VALUES (2, 2, 3, '08:00-11:30', '上午', '2026-05-18 00:00:00', 25, 10, 0);
INSERT INTO `schedule_instance` VALUES (3, 2, 3, '14:00-17:00', '下午', '2026-05-18 00:00:00', 25, 15, 0);
INSERT INTO `schedule_instance` VALUES (4, 5, 5, '08:00-11:30', '上午', '2026-05-18 00:00:00', 20, 5, 0);
INSERT INTO `schedule_instance` VALUES (5, 8, 8, '08:00-11:30', '上午', '2026-05-18 00:00:00', 15, 8, 0);
INSERT INTO `schedule_instance` VALUES (6, 12, 11, '08:00-11:30', '上午', '2026-05-18 00:00:00', 25, 12, 0);
INSERT INTO `schedule_instance` VALUES (7, 15, 13, '08:00-11:30', '上午', '2026-05-18 00:00:00', 30, 20, 0);
INSERT INTO `schedule_instance` VALUES (8, 15, 13, '14:00-17:00', '下午', '2026-05-18 00:00:00', 30, 22, 0);
INSERT INTO `schedule_instance` VALUES (9, 4, 15, '08:00-11:30', '上午', '2026-05-18 00:00:00', 25, 16, 0);
INSERT INTO `schedule_instance` VALUES (10, 10, 10, '08:00-11:30', '上午', '2026-05-18 00:00:00', 35, 20, 0);
INSERT INTO `schedule_instance` VALUES (11, 1, 2, '08:00-11:30', '上午', '2026-05-19 00:00:00', 25, 10, 0);
INSERT INTO `schedule_instance` VALUES (12, 1, 2, '14:00-17:00', '下午', '2026-05-19 00:00:00', 25, 15, 0);
INSERT INTO `schedule_instance` VALUES (13, 6, 6, '08:00-11:30', '上午', '2026-05-19 00:00:00', 20, 8, 0);
INSERT INTO `schedule_instance` VALUES (14, 9, 9, '08:00-11:30', '上午', '2026-05-19 00:00:00', 20, 12, 0);
INSERT INTO `schedule_instance` VALUES (15, 9, 9, '14:00-17:00', '下午', '2026-05-19 00:00:00', 20, 16, 0);
INSERT INTO `schedule_instance` VALUES (16, 3, 14, '08:00-11:30', '上午', '2026-05-19 00:00:00', 25, 18, 0);
INSERT INTO `schedule_instance` VALUES (17, 14, 12, '08:00-11:30', '上午', '2026-05-19 00:00:00', 20, 5, 0);
INSERT INTO `schedule_instance` VALUES (18, 14, 12, '14:00-17:00', '下午', '2026-05-19 00:00:00', 20, 8, 0);
INSERT INTO `schedule_instance` VALUES (19, 10, 10, '08:00-11:30', '上午', '2026-05-19 00:00:00', 35, 22, 0);
INSERT INTO `schedule_instance` VALUES (20, 1, 1, '14:00-17:00', '下午', '2026-05-20 00:00:00', 30, 22, 0);
INSERT INTO `schedule_instance` VALUES (21, 2, 4, '08:00-11:30', '上午', '2026-05-20 00:00:00', 20, 10, 0);
INSERT INTO `schedule_instance` VALUES (22, 5, 5, '08:00-11:30', '上午', '2026-05-20 00:00:00', 20, 12, 0);
INSERT INTO `schedule_instance` VALUES (23, 5, 5, '14:00-17:00', '下午', '2026-05-20 00:00:00', 20, 15, 0);
INSERT INTO `schedule_instance` VALUES (24, 6, 7, '08:00-11:30', '上午', '2026-05-20 00:00:00', 25, 10, 0);
INSERT INTO `schedule_instance` VALUES (25, 12, 11, '08:00-11:30', '上午', '2026-05-20 00:00:00', 25, 18, 0);
INSERT INTO `schedule_instance` VALUES (26, 15, 13, '08:00-11:30', '上午', '2026-05-20 00:00:00', 30, 25, 0);
INSERT INTO `schedule_instance` VALUES (27, 4, 15, '14:00-17:00', '下午', '2026-05-20 00:00:00', 25, 20, 0);
INSERT INTO `schedule_instance` VALUES (28, 10, 10, '08:00-11:30', '上午', '2026-05-20 00:00:00', 35, 28, 0);
INSERT INTO `schedule_instance` VALUES (29, 1, 2, '08:00-11:30', '上午', '2026-05-21 00:00:00', 25, 14, 0);
INSERT INTO `schedule_instance` VALUES (30, 1, 2, '14:00-17:00', '下午', '2026-05-21 00:00:00', 25, 18, 0);
INSERT INTO `schedule_instance` VALUES (31, 6, 6, '14:00-17:00', '下午', '2026-05-21 00:00:00', 20, 12, 0);
INSERT INTO `schedule_instance` VALUES (32, 8, 8, '08:00-11:30', '上午', '2026-05-21 00:00:00', 15, 6, 0);
INSERT INTO `schedule_instance` VALUES (33, 3, 14, '14:00-17:00', '下午', '2026-05-21 00:00:00', 25, 20, 0);
INSERT INTO `schedule_instance` VALUES (34, 3, 14, '08:00-11:30', '上午', '2026-05-21 00:00:00', 25, 15, 0);
INSERT INTO `schedule_instance` VALUES (35, 14, 12, '08:00-11:30', '上午', '2026-05-21 00:00:00', 20, 8, 0);
INSERT INTO `schedule_instance` VALUES (36, 14, 12, '14:00-17:00', '下午', '2026-05-21 00:00:00', 20, 12, 0);
INSERT INTO `schedule_instance` VALUES (37, 10, 10, '08:00-11:30', '上午', '2026-05-21 00:00:00', 35, 30, 0);
INSERT INTO `schedule_instance` VALUES (38, 2, 3, '08:00-11:30', '上午', '2026-05-22 00:00:00', 25, 12, 0);
INSERT INTO `schedule_instance` VALUES (39, 2, 4, '14:00-17:00', '下午', '2026-05-22 00:00:00', 20, 15, 0);
INSERT INTO `schedule_instance` VALUES (40, 6, 7, '08:00-11:30', '上午', '2026-05-22 00:00:00', 25, 18, 0);
INSERT INTO `schedule_instance` VALUES (41, 6, 7, '14:00-17:00', '下午', '2026-05-22 00:00:00', 25, 20, 0);
INSERT INTO `schedule_instance` VALUES (42, 9, 9, '08:00-11:30', '上午', '2026-05-22 00:00:00', 20, 10, 0);
INSERT INTO `schedule_instance` VALUES (43, 12, 11, '08:00-11:30', '上午', '2026-05-22 00:00:00', 25, 15, 0);
INSERT INTO `schedule_instance` VALUES (44, 4, 15, '08:00-11:30', '上午', '2026-05-22 00:00:00', 25, 19, 0);
INSERT INTO `schedule_instance` VALUES (45, 10, 10, '08:00-11:30', '上午', '2026-05-22 00:00:00', 35, 25, 0);
INSERT INTO `schedule_instance` VALUES (46, 3, 16, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (47, 3, 16, '14:00-17:00', '下午', '2026-06-04 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (48, 4, 17, '08:00-11:30', '上午', '2026-06-02 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (49, 4, 17, '14:00-17:00', '下午', '2026-06-05 00:00:00', 20, 20, 0);
INSERT INTO `schedule_instance` VALUES (50, 7, 18, '08:00-11:30', '上午', '2026-06-01 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (51, 7, 18, '14:00-17:00', '下午', '2026-06-03 00:00:00', 20, 20, 0);
INSERT INTO `schedule_instance` VALUES (52, 11, 19, '08:00-11:30', '上午', '2026-06-02 00:00:00', 20, 20, 0);
INSERT INTO `schedule_instance` VALUES (53, 11, 19, '14:00-17:00', '下午', '2026-06-04 00:00:00', 18, 18, 0);
INSERT INTO `schedule_instance` VALUES (54, 13, 20, '08:00-11:30', '上午', '2026-06-03 00:00:00', 28, 28, 0);
INSERT INTO `schedule_instance` VALUES (55, 13, 20, '14:00-17:00', '下午', '2026-06-05 00:00:00', 22, 22, 0);
INSERT INTO `schedule_instance` VALUES (56, 16, 21, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (57, 16, 21, '14:00-17:00', '下午', '2026-06-05 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (58, 17, 22, '08:00-11:30', '上午', '2026-06-02 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (59, 17, 22, '14:00-17:00', '下午', '2026-06-04 00:00:00', 20, 20, 0);
INSERT INTO `schedule_instance` VALUES (60, 18, 23, '08:00-11:30', '上午', '2026-06-01 00:00:00', 35, 35, 0);
INSERT INTO `schedule_instance` VALUES (61, 18, 23, '14:00-17:00', '下午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (62, 5, 24, '08:00-11:30', '上午', '2026-06-02 00:00:00', 28, 28, 0);
INSERT INTO `schedule_instance` VALUES (63, 5, 24, '14:00-17:00', '下午', '2026-06-05 00:00:00', 22, 22, 0);
INSERT INTO `schedule_instance` VALUES (64, 8, 25, '08:00-11:30', '上午', '2026-06-03 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (65, 8, 25, '14:00-17:00', '下午', '2026-06-04 00:00:00', 20, 20, 0);
INSERT INTO `schedule_instance` VALUES (66, 12, 26, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (67, 12, 26, '14:00-17:00', '下午', '2026-06-05 00:00:00', 25, 25, 0);
INSERT INTO `schedule_instance` VALUES (68, 15, 27, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (69, 15, 27, '14:00-17:00', '下午', '2026-06-04 00:00:00', 24, 24, 0);
INSERT INTO `schedule_instance` VALUES (70, 2, 3, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (71, 2, 4, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (72, 6, 7, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (73, 6, 7, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (74, 9, 9, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (75, 10, 10, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (76, 12, 11, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (77, 4, 15, '08:00-11:30', '上午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (78, 4, 17, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (79, 13, 20, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (80, 16, 21, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (81, 5, 24, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (82, 12, 26, '14:00-17:00', '下午', '2026-05-29 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (83, 1, 1, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (84, 2, 3, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 29, 0);
INSERT INTO `schedule_instance` VALUES (85, 2, 3, '14:00-17:00', '下午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (86, 5, 5, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (87, 8, 8, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (88, 10, 10, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (89, 12, 11, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (90, 15, 13, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (91, 15, 13, '14:00-17:00', '下午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (92, 4, 15, '08:00-11:30', '上午', '2026-06-01 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (93, 1, 2, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (94, 1, 2, '14:00-17:00', '下午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (95, 6, 6, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (96, 9, 9, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (97, 9, 9, '14:00-17:00', '下午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (98, 10, 10, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (99, 14, 12, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (100, 14, 12, '14:00-17:00', '下午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (101, 3, 14, '08:00-11:30', '上午', '2026-06-02 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (102, 1, 1, '14:00-17:00', '下午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (103, 2, 4, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (104, 5, 5, '14:00-17:00', '下午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (105, 5, 5, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (106, 6, 7, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (107, 10, 10, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (108, 12, 11, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (109, 15, 13, '08:00-11:30', '上午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (110, 4, 15, '14:00-17:00', '下午', '2026-06-03 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (111, 1, 2, '08:00-11:30', '上午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (112, 1, 2, '14:00-17:00', '下午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (113, 6, 6, '14:00-17:00', '下午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (114, 8, 8, '08:00-11:30', '上午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (115, 10, 10, '08:00-11:30', '上午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (116, 14, 12, '08:00-11:30', '上午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (117, 14, 12, '14:00-17:00', '下午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (118, 3, 14, '14:00-17:00', '下午', '2026-06-04 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (119, 3, 14, '08:00-11:30', '上午', '2026-06-04 00:00:00', 30, 29, 0);
INSERT INTO `schedule_instance` VALUES (120, 2, 3, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (121, 2, 4, '14:00-17:00', '下午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (122, 6, 7, '14:00-17:00', '下午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (123, 6, 7, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (124, 9, 9, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (125, 10, 10, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (126, 12, 11, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);
INSERT INTO `schedule_instance` VALUES (127, 4, 15, '08:00-11:30', '上午', '2026-06-05 00:00:00', 30, 30, 0);

-- ----------------------------
-- Table structure for schedule_template
-- ----------------------------
DROP TABLE IF EXISTS `schedule_template`;
CREATE TABLE `schedule_template`  (
  `template_id` int NOT NULL AUTO_INCREMENT COMMENT '固定排班ID',
  `dept_id` int NULL DEFAULT NULL COMMENT '科室ID',
  `doctor_id` int NULL DEFAULT NULL COMMENT '医生ID',
  `time_period` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间段 如10:00-11:30',
  `ampm` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '上午/下午',
  `day_of_week` int NOT NULL COMMENT '星期几 1:周一 2:周二 3:周三 4:周四 5:周五 6:周六 7:周日',
  PRIMARY KEY (`template_id`) USING BTREE,
  INDEX `dept_id`(`dept_id` ASC) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC) USING BTREE,
  CONSTRAINT `schedule_template_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `schedule_template_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`doctor_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '静态排班表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of schedule_template
-- ----------------------------
INSERT INTO `schedule_template` VALUES (1, 1, 1, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (2, 1, 1, '14:00-17:00', '下午', 3);
INSERT INTO `schedule_template` VALUES (3, 1, 2, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (4, 1, 2, '14:00-17:00', '下午', 2);
INSERT INTO `schedule_template` VALUES (5, 1, 2, '08:00-11:30', '上午', 4);
INSERT INTO `schedule_template` VALUES (6, 1, 2, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (7, 2, 3, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (8, 2, 3, '14:00-17:00', '下午', 1);
INSERT INTO `schedule_template` VALUES (9, 2, 3, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (10, 2, 4, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (11, 2, 4, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (12, 5, 5, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (13, 5, 5, '14:00-17:00', '下午', 3);
INSERT INTO `schedule_template` VALUES (14, 5, 5, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (15, 6, 6, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (16, 6, 6, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (17, 6, 7, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (18, 6, 7, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (19, 6, 7, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (20, 8, 8, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (21, 8, 8, '08:00-11:30', '上午', 4);
INSERT INTO `schedule_template` VALUES (22, 9, 9, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (23, 9, 9, '14:00-17:00', '下午', 2);
INSERT INTO `schedule_template` VALUES (24, 9, 9, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (25, 10, 10, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (26, 10, 10, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (27, 10, 10, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (28, 10, 10, '08:00-11:30', '上午', 4);
INSERT INTO `schedule_template` VALUES (29, 10, 10, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (30, 12, 11, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (31, 12, 11, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (32, 12, 11, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (33, 14, 12, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (34, 14, 12, '14:00-17:00', '下午', 2);
INSERT INTO `schedule_template` VALUES (35, 14, 12, '08:00-11:30', '上午', 4);
INSERT INTO `schedule_template` VALUES (36, 14, 12, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (37, 15, 13, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (38, 15, 13, '14:00-17:00', '下午', 1);
INSERT INTO `schedule_template` VALUES (39, 15, 13, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (40, 3, 14, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (41, 3, 14, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (42, 3, 14, '08:00-11:30', '上午', 4);
INSERT INTO `schedule_template` VALUES (43, 4, 15, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (44, 4, 15, '14:00-17:00', '下午', 3);
INSERT INTO `schedule_template` VALUES (45, 4, 15, '08:00-11:30', '上午', 5);
INSERT INTO `schedule_template` VALUES (46, 3, 16, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (47, 3, 16, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (48, 4, 17, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (49, 4, 17, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (50, 7, 18, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (51, 7, 18, '14:00-17:00', '下午', 3);
INSERT INTO `schedule_template` VALUES (52, 11, 19, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (53, 11, 19, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (54, 13, 20, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (55, 13, 20, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (56, 16, 21, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (57, 16, 21, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (58, 17, 22, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (59, 17, 22, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (60, 18, 23, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (61, 18, 23, '14:00-17:00', '下午', 3);
INSERT INTO `schedule_template` VALUES (62, 5, 24, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (63, 5, 24, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (64, 8, 25, '08:00-11:30', '上午', 3);
INSERT INTO `schedule_template` VALUES (65, 8, 25, '14:00-17:00', '下午', 4);
INSERT INTO `schedule_template` VALUES (66, 12, 26, '08:00-11:30', '上午', 1);
INSERT INTO `schedule_template` VALUES (67, 12, 26, '14:00-17:00', '下午', 5);
INSERT INTO `schedule_template` VALUES (68, 15, 27, '08:00-11:30', '上午', 2);
INSERT INTO `schedule_template` VALUES (69, 15, 27, '14:00-17:00', '下午', 4);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `gender` int NULL DEFAULT NULL COMMENT '性别 1:男 2:女',
  `id_card` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号',
  `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `avatar` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `native_place` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '籍贯',
  `city` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '所在城市',
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '家庭住址',
  `password` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '密码 MD5加密',
  `salt` char(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '加密盐',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `id_card`(`id_card` ASC) USING BTREE,
  UNIQUE INDEX `phone`(`phone` ASC) USING BTREE,
  UNIQUE INDEX `email`(`email` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, '张三', 1, '110101199001011111', '13900001001', 'zhangsan@qq.com', 'https://example.com/avatar/1.jpg', '山东', '北京', '北京市朝阳区建国路1000号', 'a30fd62c0d0726d7f5e5133cf14df854', 'abc123', '2026-05-16 15:22:43', '2026-05-29 16:16:51');
INSERT INTO `sys_user` VALUES (2, '李四', 2, '110101199202022222', '13900001002', 'lisi@qq.com', 'https://example.com/avatar/2.jpg', '河北', '北京', '北京市海淀区中关村大街66号', 'b4d2e3fd0353bfbc10577d19c2754bd3', 'def456', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (3, '王五', 1, '110101198803033333', '13900001003', 'wangwu@qq.com', NULL, '河南', '北京', '北京市西城区复兴路18号', '87c47105c08786d6aff8f78ddd0a7809', 'ghi789', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (4, '赵六', 2, '110101199504044444', '13900001004', 'zhaoliu@qq.com', 'https://example.com/avatar/4.jpg', '湖南', '北京', '北京市东城区东直门外大街42号', '144a132abf76a75fe26dcafa1d2dd5ad', 'jkl012', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (5, '孙七', 1, '110101199105055555', '13900001005', 'sunqi@qq.com', NULL, '湖北', '北京', '北京市丰台区南三环西路12号', 'da53b134196dd5fc9b31b398f4509c0a', 'mno345', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (6, NULL, NULL, NULL, '15021042008', NULL, NULL, NULL, NULL, NULL, '9a6303fdcb4742e9eac4235f3f842ff5', 'h4Yz5jqiFpxbKnJ5', '2026-05-24 17:04:25', '2026-05-24 17:04:25');
INSERT INTO `sys_user` VALUES (7, NULL, NULL, NULL, '13900002008', NULL, NULL, NULL, NULL, NULL, '2c0d53154b31607066e6345802b010d9', '0Vifzry2VsCyapx5', '2026-05-26 16:12:10', '2026-05-26 16:12:10');
INSERT INTO `sys_user` VALUES (8, '梅阳', 1, '510902198607102512', '18994640229', NULL, NULL, NULL, NULL, '上海阳光小区', '3ba28e09f7c1da827d634dc8a6450815', 'OD7s7TfaIzv37GUm', '2026-05-29 18:32:03', '2026-05-29 19:48:13');

SET FOREIGN_KEY_CHECKS = 1;
