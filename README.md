# HosWeb 后端服务

本仓库主要包含 HosWeb 医院预约挂号项目的后端服务。后端基于 Spring Boot 提供 REST API，负责用户注册登录、Session 登录态维护、科室与医生查询、排班生成与查询、预约挂号、就诊人管理、个人信息维护以及预约/就诊记录查询。



## 必看注意事项！！！

### 后端跑不起来？
看pom.xml有没有同步项目？外部工具列表有没有一堆mvn工具？

看application.yml，数据库名字有没有改成自己的，密码有没有改？？端口对吗？？

看数据库连接了吗？

看数据库数据同步了吗？

目前数据为v4，前后端都有数据文件夹，自行查看

### 前端跑不起来？

我做好版本适配了。

有bug直接反馈

## 技术栈

- Java 17
- Spring Boot 3.2.12
- Maven
- MyBatis-Plus 3.5.6
- MySQL 8.x
- Druid
- Lombok
- Knife4j

## 项目结构

```text
HosWeb/
├─ hosweb/                         # Spring Boot 后端项目
│  ├─ pom.xml
│  └─ src/main/
│     ├─ java/com/ocean/
│     │  ├─ controller/            # 接口层
│     │  ├─ dto/                   # 请求 DTO
│     │  ├─ entity/                # 数据库实体
│     │  ├─ mapper/                # MyBatis Mapper
│     │  ├─ runner/                # 启动时执行的初始化任务
│     │  ├─ service/               # 业务接口
│     │  ├─ service/impl/          # 业务实现
│     │  ├─ util/                  # 工具类
│     │  └─ vo/                    # 响应 VO
│     └─ resources/
│        ├─ application.yml
│        └─ mapper/                # MyBatis XML
└─ 数据库表设计/                    # 建表、测试数据、补充数据脚本
```

## 数据库

默认数据库配置位于：

```text
hosweb/src/main/resources/application.yml
```

当前默认连接：

```yaml
server:
  port: 9002
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/hosdatabase
    username: root
    password: ZycTxy060623
```

可使用 `数据库表设计/` 下的 SQL 初始化数据。当前主要数据脚本包括：

- `hosdatabase_data_v3.sql`
- `hosdatabase_data_v2.1.sql`
- `insert_doctors_v2_1.sql`

具体使用哪份脚本以当前数据库状态为准。

## 启动方式

进入后端项目目录：

```bash
cd hosweb
```

编译：

```bash
mvn -DskipTests compile
```

启动：

```bash
mvn spring-boot:run
```

默认访问地址：

```text
http://127.0.0.1:9002
```

局域网访问时，前端 `BASE_PATH` 可以配置为后端机器 IP，例如：

```text
http://10.199.12.32:9002
```

## 登录态说明

当前系统使用 `HttpSession` 识别登录用户。

登录成功后，后端会返回 `JSESSIONID` Cookie。前端后续请求需要携带：

```http
Cookie: JSESSIONID=xxxxx
```

注意：

- 登录接口和后续接口必须使用同一个 host，例如都使用 `10.199.12.32:9002`
- 不要登录用 `localhost`，查询用 IP
- 有些客户端中响应头名称可能是小写 `set-cookie`

## 主要接口

### 用户接口

#### 登录

```http
POST /api/user/login
Content-Type: application/json
```

```json
{
  "phone": "13900001001",
  "password": "Zyc060623"
}
```

#### 注册

```http
POST /api/user/register
Content-Type: application/json
```

```json
{
  "phone": "15021042008",
  "password": "Abc12345!"
}
```

密码保存逻辑：

```text
MD5(明文密码 + salt)
```

#### 获取个人信息

```http
GET /api/user/info
Cookie: JSESSIONID=xxxxx
```

返回字段：

```json
{
  "name": "张三",
  "gender": "男",
  "idCard": "110101199001011111",
  "phone": "13900001001",
  "address": "北京市朝阳区建国路88号"
}
```

#### 修改个人信息

```http
POST /api/user/update
Content-Type: application/json
Cookie: JSESSIONID=xxxxx
```

```json
{
  "name": "张三",
  "gender": 1,
  "idCard": "110101199001011111",
  "phone": "13900001001",
  "address": "北京市朝阳区建国路88号"
}
```

`gender` 取值：

```text
1 = 男
2 = 女
```

### 科室与医生

#### 查询科室分类

```http
GET /api/dept/category
```

#### 按科室查询医生

```http
GET /api/dept/doctors?deptId=1
```

返回示例：

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "doctorId": 1,
      "name": "张伟",
      "titleLevel": 4,
      "deptName": "心血管内科"
    }
  ]
}
```

`titleLevel` 说明：

```text
1 = 医师
2 = 主治医师
3 = 副主任医生
4 = 主任医生
```

### 排班

#### 查询医生未来 7 天排班

```http
GET /api/schedule?doctorId=1
```

返回按日期分组：

```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "date": "2026-05-29",
      "slots": [
        {
          "scheduleId": 1,
          "time": "08:00-11:30",
          "ampm": "上午",
          "remain": 18
        }
      ]
    }
  ]
}
```

## 就诊人

#### 查询当前用户就诊人

```http
GET /api/patient/list
Cookie: JSESSIONID=xxxxx
```

#### 添加就诊人

```http
POST /api/patient/add
Content-Type: application/json
Cookie: JSESSIONID=xxxxx
```

```json
{
  "name": "张小明",
  "gender": 1,
  "idCard": "110101201501011111",
  "phone": "13900001001"
}
```

## 预约

#### 创建预约

```http
POST /api/appointment
Content-Type: application/json
Cookie: JSESSIONID=xxxxx
```

```json
{
  "scheduleId": 1,
  "patientId": 1
}
```

后端逻辑：

- 从 session 获取当前用户
- 校验就诊人属于当前用户
- 校验排班存在且未删除
- 根据医生 `titleLevel` 自动判断号种：
  - `titleLevel >= 3` 为专家号
  - 其他为普通号
- 条件扣减 `schedule_instance.remain_count`
- 插入 `appointment`
- 返回预约号和就诊时间

成功返回：

```json
{
  "code": 200,
  "message": "预约成功",
  "data": {
    "appointmentNo": "016",
    "visitTime": "2026-05-29 08:00:00"
  }
}
```

#### 查询预约记录

```http
GET /api/appointment/list
Cookie: JSESSIONID=xxxxx
```

返回字段：

```json
{
  "appointmentId": 1,
  "appointmentNo": "016",
  "deptName": "心血管内科",
  "doctorName": "张伟",
  "titleLevel": 4,
  "visitTime": "2026-05-29T08:00:00",
  "status": 1,
  "appointmentType": 2
}
```

#### 查询就诊历史

```http
GET /api/appointment/history
Cookie: JSESSIONID=xxxxx
```

只返回：

```text
status >= 3
```

预约状态：

```text
1 = 预约中
2 = 已取消
3 = 已报到
4 = 已完成
```

预约类型：

```text
1 = 普通号
2 = 专家号
```

## 启动时自动任务

项目启动时会执行两个演示用初始化任务：

### 补齐未来 7 天排班

文件：

```text
ScheduleInstanceInitRunner
```

逻辑：

- 根据 `schedule_template` 生成今天到未来 7 天的 `schedule_instance`
- 已存在的不重复生成
- 过去排班不删除
- 默认号源数为 30

### 自动完成过期预约

文件：

```text
AppointmentStatusInitRunner
```

逻辑：

```sql
UPDATE appointment
SET status = 4
WHERE status = 1
  AND visit_time < NOW();
```

## 统一响应格式

成功：

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

失败：

```json
{
  "code": 100401,
  "message": "用户未登录",
  "data": null
}
```

常见业务错误码：

```text
100400 = 参数错误
100401 = 未登录或登录失败
100403 = 无权限访问当前资源
100409 = 数据冲突，例如重复预约、手机号已存在
100901 = 新增失败
100902 = 修改失败
100903 = 删除失败
```

## 注意事项

- 当前项目是演示系统，安全策略较轻量。
- 当前登录态依赖 session，不是 token。
- 当前密码使用 MD5 加盐方式，仅适合课程/演示项目，不建议直接用于生产。
- `application.yml` 中存在本地数据库账号密码，正式提交或部署前应改为环境变量。
- 部分历史中文文件存在编码异常，建议统一使用 UTF-8。
