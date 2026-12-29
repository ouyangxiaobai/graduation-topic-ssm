# 毕业设计选题与过程管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/59733) · [GitHub](https://github.com/ouyangxiaobai/graduation-topic-ssm) · [Gitee](https://gitee.com/asdfasdasdfe/graduation-topic-ssm)

课题从发布和选择进入开题、中期检查及答辩环节。ProjectController 维护题目，KtbgController、ZqjcController 与 DabianController 分别对应三个阶段。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 选题系统首页

![选题系统首页](docs/1.jpg)

### 工作台

![工作台](docs/2.jpg)

### 课题信息维护

![课题信息维护](docs/3.jpg)

### 内容编辑

![内容编辑](docs/4.jpg)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 24 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE ssm_graduationsheji_manager123 CHARACTER SET utf8mb4;
USE ssm_graduationsheji_manager123;
SOURCE schema.sql;
~~~

## 部署应用

在 [jdbc.properties](src/main/resources/jdbc.properties) 设置 jdbc.jdbcUrl、jdbc.user 和 jdbc.password。使用 JDK 8 和 Maven 3，在 pom.xml 所在目录运行 `mvn clean package`，将 target 下的 WAR 部署至 Tomcat 8.5，按实际上下文路径访问。 已移除固定初始口令，请在本地为测试用户设置独立密码。

请勿将本机数据库口令提交到仓库。

## 功能检查

教师发布一个测试课题，学生选择后检查选题状态。再用模拟材料验证开题记录与中期检查的关联。

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
