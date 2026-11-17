-- 教材第 5 章：新闻发布系统数据库
-- 用法：mysql -u jianying -pjianying < jsp-src/sql/newsdb.sql
--       （或在 MySQL 命令行里 source 本文件）

create database if not exists newsdb default character set utf8mb4;

use newsdb;

-- 用户表（教材 1.3 节给出的表结构）
create table if not exists user (
    id       int(11) NOT NULL AUTO_INCREMENT,
    username varchar(20),
    password varchar(20),
    gender   varchar(10),
    resume   varchar(100),
    PRIMARY KEY (id)
);

-- 初始管理员账号（教材图 5.3）
delete from user where username = 'admin';
insert into user values(1, 'admin', 'admin', 'male', 'Administrator');