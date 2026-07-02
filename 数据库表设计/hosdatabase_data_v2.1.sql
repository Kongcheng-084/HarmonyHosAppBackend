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

 Date: 26/05/2026 15:27:12
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, '张三', 1, '110101199001011111', '13900001001', 'zhangsan@qq.com', 'https://example.com/avatar/1.jpg', '山东', '北京', '北京市朝阳区建国路88号', 'a30fd62c0d0726d7f5e5133cf14df854', 'abc123', '2026-05-16 15:22:43', '2026-05-26 15:16:42');
INSERT INTO `sys_user` VALUES (2, '李四', 2, '110101199202022222', '13900001002', 'lisi@qq.com', 'https://example.com/avatar/2.jpg', '河北', '北京', '北京市海淀区中关村大街66号', 'b4d2e3fd0353bfbc10577d19c2754bd3', 'def456', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (3, '王五', 1, '110101198803033333', '13900001003', 'wangwu@qq.com', NULL, '河南', '北京', '北京市西城区复兴路18号', '87c47105c08786d6aff8f78ddd0a7809', 'ghi789', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (4, '赵六', 2, '110101199504044444', '13900001004', 'zhaoliu@qq.com', 'https://example.com/avatar/4.jpg', '湖南', '北京', '北京市东城区东直门外大街42号', '144a132abf76a75fe26dcafa1d2dd5ad', 'jkl012', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (5, '孙七', 1, '110101199105055555', '13900001005', 'sunqi@qq.com', NULL, '湖北', '北京', '北京市丰台区南三环西路12号', 'da53b134196dd5fc9b31b398f4509c0a', 'mno345', '2026-05-16 15:22:43', '2026-05-16 15:22:43');
INSERT INTO `sys_user` VALUES (6, NULL, NULL, NULL, '15021042008', NULL, NULL, NULL, NULL, NULL, '9a6303fdcb4742e9eac4235f3f842ff5', 'h4Yz5jqiFpxbKnJ5', '2026-05-24 17:04:25', '2026-05-24 17:04:25');

SET FOREIGN_KEY_CHECKS = 1;
