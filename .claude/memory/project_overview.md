---
name: project-overview
description: 医院预约挂号系统 — 项目概述、技术栈、数据库结构、模块架构
metadata:
  type: project
---

**项目名称**: 医院预约挂号系统
**描述**: 基于 Spring Boot 3 的预约挂号平台，包含客户端（用户挂号/取消）和后台管理系统（科室/医生/排班管理）
**技术栈**: Java 17 / Spring Boot 3.2.12 / MyBatis-Plus 3.5.6 / MySQL 8.x / Druid / Redis / Lombok / Hutool / FastJSON / Knife4j
**IDE**: IntelliJ IDEA
**端口**: 9002

**项目结构**: 单模块项目（Hosweb），所有代码在 `hosweb/src/main/java/com/ocean/` 下

**已完成的 8 张表 CRUD（Entity → Mapper → XML → Service → Controller）**:
| 表 | Controller 路径 |
|---|---|
| sys_user (用户) | `/his/user` |
| dept_category (科室分类) | `/his/category` |
| department (科室) | `/his/department` |
| doctor (医生) | `/his/doctor` |
| schedule_template (静态排班) | `/his/schedule/template` |
| schedule_instance (动态排班) | `/his/schedule/instance` |
| patient (就诊人) | `/his/patient` |
| appointment (预约记录) | `/his/appointment` |

**数据库**: `hosdatabase`，8 张表，DDL 见 `hospital_appointment.sql`，测试数据见 `hospital_test_data.sql`（约 180 条记录）

**关键文件**:
- `预约挂号流程.md` — 需求分析与数据库表设计文档
- `hospital_appointment.sql` — MySQL 建表脚本
- `hospital_test_data.sql` — 测试数据
- `ResponseData` — 统一响应封装（code=200 正常，含 success/createFail/modifyFail/deleteFail 工厂方法）

**注意事项**:
- Lombok 1.18.38（需兼容 Java 25 运行环境）
- 启动类需加 `@MapperScan("com.ocean.mapper")`
- 所有 Controller 返回 `ResponseData`，增删改用 `success()`/`createFail()`/`modifyFail()`/`deleteFail()`

**核心业务流程**: 登录 → 选科室 → 选医生 → 选时间 → 挂号 → 取消
