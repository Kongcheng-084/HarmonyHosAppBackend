-- 预约挂号系统数据库建表语句
-- 数据库: hospital_appointment



USE hosdatabase;

-- 1. 用户表
CREATE TABLE `sys_user` (
    `user_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    `name` VARCHAR(10) NOT NULL COMMENT '姓名',
    `gender` INT NOT NULL COMMENT '性别 1:男 2:女',
    `id_card` CHAR(18) NOT NULL UNIQUE COMMENT '身份证号',
    `phone` CHAR(11) NOT NULL UNIQUE COMMENT '手机号',
    `email` VARCHAR(100) UNIQUE COMMENT '邮箱',
    `avatar` VARCHAR(2000) COMMENT '头像',
    `native_place` VARCHAR(50) COMMENT '籍贯',
    `city` VARCHAR(30) COMMENT '所在城市',
    `address` VARCHAR(500) COMMENT '家庭住址',
    `password` CHAR(32) NOT NULL COMMENT '密码 MD5加密',
    `salt` CHAR(16) NOT NULL COMMENT '加密盐',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 2. 科室分类表
CREATE TABLE `dept_category` (
    `category_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '分类ID',
    `category_name` CHAR(50) NOT NULL UNIQUE COMMENT '分类名称'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='科室分类表';

-- 3. 科室表
CREATE TABLE `department` (
    `dept_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '科室ID',
    `dept_name` VARCHAR(50) NOT NULL COMMENT '科室名称',
    `dept_code` CHAR(8) NOT NULL COMMENT '科室编号',
    `category_id` INT COMMENT '所属科室分类ID',
    `sort_index` INT DEFAULT 0 COMMENT '排序索引',
    `deleted` INT DEFAULT 0 COMMENT '删除标志 0:未删除 1:已删除',
    FOREIGN KEY (`category_id`) REFERENCES `dept_category`(`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='科室表';

-- 4. 医生表
CREATE TABLE `doctor` (
    `doctor_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '医生ID',
    `name` VARCHAR(10) NOT NULL COMMENT '姓名',
    `work_no` CHAR(10) NOT NULL UNIQUE COMMENT '工号',
    `gender` INT NOT NULL COMMENT '性别 1:男 2:女',
    `dept_id` INT COMMENT '所属科室ID',
    `id_card` CHAR(18) COMMENT '身份证号码',
    `phone` CHAR(11) COMMENT '手机号',
    `email` VARCHAR(100) COMMENT '邮箱',
    `native_place` VARCHAR(50) COMMENT '籍贯',
    `political_status` CHAR(10) COMMENT '政治面貌',
    `education` VARCHAR(20) COMMENT '学历',
    `title_level` INT COMMENT '职称等级 1:医师 2:主治医师 3:副主任医生 4:主任医生',
    `resume` VARCHAR(2000) COMMENT '个人履历',
    `hire_date` DATETIME COMMENT '入职时间',
    `address` VARCHAR(200) COMMENT '家庭住址',
    FOREIGN KEY (`dept_id`) REFERENCES `department`(`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='医生表';

-- 5. 静态排班表（固定排班规则）
CREATE TABLE `schedule_template` (
    `template_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '固定排班ID',
    `dept_id` INT COMMENT '科室ID',
    `doctor_id` INT COMMENT '医生ID',
    `time_period` CHAR(11) COMMENT '时间段 如10:00-11:30',
    `ampm` CHAR(2) COMMENT '上午/下午',
    `day_of_week` INT NOT NULL COMMENT '星期几 1:周一 2:周二 3:周三 4:周四 5:周五 6:周六 7:周日',
    FOREIGN KEY (`dept_id`) REFERENCES `department`(`dept_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES `doctor`(`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='静态排班表';

-- 6. 动态排班表（具体日期的实际排班）
CREATE TABLE `schedule_instance` (
    `instance_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '实际排班ID',
    `dept_id` INT COMMENT '科室ID',
    `doctor_id` INT COMMENT '医生ID',
    `time_period` CHAR(11) COMMENT '时间段 如10:00-11:30',
    `ampm` CHAR(2) COMMENT '上午/下午',
    `schedule_date` DATETIME NOT NULL COMMENT '日期',
    `total_count` INT NOT NULL COMMENT '总号数',
    `remain_count` INT NOT NULL COMMENT '剩余号数',
    `deleted` INT DEFAULT 0 COMMENT '删除标志 0:未删除 1:已删除',
    FOREIGN KEY (`dept_id`) REFERENCES `department`(`dept_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES `doctor`(`doctor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='动态排班表';

-- 8. 就诊人表
CREATE TABLE `patient` (
    `patient_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '就诊人ID',
    `name` VARCHAR(10) NOT NULL COMMENT '姓名',
    `gender` INT NOT NULL COMMENT '性别 1:男 2:女',
    `id_card` CHAR(18) COMMENT '身份证号',
    `phone` CHAR(11) COMMENT '手机号',
    `user_id` INT COMMENT '所属用户ID',
    FOREIGN KEY (`user_id`) REFERENCES `sys_user`(`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='就诊人表';


-- 7. 预约记录表
CREATE TABLE `appointment` (
    `appointment_id` INT PRIMARY KEY AUTO_INCREMENT COMMENT '预约ID',
    `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `user_id` INT COMMENT '预约用户ID',
    `patient_id` INT COMMENT '就诊人ID',
    `dept_id` INT COMMENT '预约科室ID',
    `appointment_type` INT COMMENT '预约类型 1:普通号 2:专家号',
    `doctor_id` INT COMMENT '预约医生ID',
    `visit_time` DATETIME COMMENT '就诊时间',
    `status` INT DEFAULT 1 COMMENT '预约状态 1:预约中 2:已取消 3:已报到 4:已完成',
    `schedule_id` INT COMMENT '预约时间段ID(关联动态排班表)',
    `appointment_no` VARCHAR(10) COMMENT '预约号',
    FOREIGN KEY (`user_id`) REFERENCES `sys_user`(`user_id`),
    FOREIGN KEY (`patient_id`) REFERENCES `patient`(`patient_id`),
    FOREIGN KEY (`dept_id`) REFERENCES `department`(`dept_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES `doctor`(`doctor_id`),
    FOREIGN KEY (`schedule_id`) REFERENCES `schedule_instance`(`instance_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预约记录表';

