# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Info

**医院预约挂号系统** — 基于 Spring Boot 3 的预约挂号平台，包含客户端（用户挂号/取消）和后台管理系统（科室/医生/排班管理）。

## Tech Stack

- **Java 25** / **Spring Boot 3.2.12**
- **Maven 多模块项目** — 根 `pom.xml` 仅做 dependencyManagement，实际模块在其下
- **MyBatis-Plus 3.5.6** — ORM 框架
- **MySQL 8.x** / **Druid 1.2.24** — 数据库与连接池
- **Redis** — 缓存
- **Thymeleaf** — 模板引擎
- **Knife4j** — API 文档
- **Lombok / Hutool / FastJSON** — 工具类
- **IntelliJ IDEA** — 开发 IDE

## Key Files

- `预约挂号流程.md` — 需求分析与数据库表设计文档
- `hospital_appointment.sql` — MySQL 建表脚本（8 张表：用户、科室分类、科室、医生、静态排班、动态排班、预约记录、就诊人）

## Architecture

```
Hosweb/          (Maven parent, packaging=pom, 仅定义依赖版本)
  └── 子模块待创建
```

目前仅有父 POM，子模块尚未创建。按设计文档规划，系统分为两部分：
- **平台管理系统**（后台）：科室管理、科室分类、医生管理、排班管理
- **客户端**（前台）：预约挂号、取消挂号、添加就诊人、个人中心

## Database

数据库名: `hospital_appointment`，8 张核心表，DDL 见 `hospital_appointment.sql`。

核心业务流程: `登录 → 选科室 → 选医生 → 选时间 → 挂号 → 取消`
