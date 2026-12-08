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

-- ---------------------------------------------------------------------------
-- 教材第 6 章 6.4 节：新闻模块的两张表（页 190）
-- ---------------------------------------------------------------------------

-- 新闻表
create table if not exists news (
    id       int(11) NOT NULL AUTO_INCREMENT,
    title    varchar(100) DEFAULT NULL,
    content  text,
    author   varchar(11)  DEFAULT NULL,
    pubtime  varchar(20)  DEFAULT NULL,
    keyword  varchar(60)  DEFAULT NULL,
    note     varchar(100) DEFAULT NULL,
    newstype int(11)      DEFAULT NULL,
    acnumber int(11)      DEFAULT '0',
    PRIMARY KEY (id)
);

-- 新闻类别表
create table if not exists newtype (
    id      int(11) NOT NULL,
    newtype varchar(20) DEFAULT NULL,
    PRIMARY KEY (id)
);

-- 两条类别记录（1=校内，2=社会）
delete from newtype;
insert into newtype values ('1', '校内');
insert into newtype values ('2', '社会');

-- 演示用新闻数据（首次导入时写入；重复执行会跳过已存在的标题）
insert into news (title, content, author, pubtime, keyword, note, newstype, acnumber)
select * from (
    select '人工智能产业发展再现新趋势' as title,
           '世界人工智能大会近日在上海召开。今年大会的主题是“智联世界众志成城”，为业界和大众带来了一场人工智能发展新技术、新成果、新观点的盛宴。' as content,
           'admin' as author, '2021-09-06 16:03:53' as pubtime,
           '人工智能' as keyword, '' as note, 2 as newstype, 19 as acnumber
) t where not exists (select 1 from news where title = '人工智能产业发展再现新趋势');

insert into news (title, content, author, pubtime, keyword, note, newstype, acnumber)
select * from (
    select '《数据安全法》带来新的千亿级市场' as title,
           '《中华人民共和国数据安全法》正式施行，数据安全产业迎来新的发展机遇，市场规模有望突破千亿元。' as content,
           'admin' as author, '2021-09-06 16:06:23' as pubtime,
           '数据安全' as keyword, '' as note, 2 as newstype, 12 as acnumber
) t where not exists (select 1 from news where title = '《数据安全法》带来新的千亿级市场');

insert into news (title, content, author, pubtime, keyword, note, newstype, acnumber)
select * from (
    select '图书馆积极开展"微平台"建设' as title,
           '我校图书馆依托微信公众平台开展借阅提醒、座位预约等服务，师生使用量稳步提升。' as content,
           'admin' as author, '2021-09-04 16:18:52' as pubtime,
           '图书馆' as keyword, '' as note, 1 as newstype, 7 as acnumber
) t where not exists (select 1 from news where title = '图书馆积极开展"微平台"建设');

insert into news (title, content, author, pubtime, keyword, note, newstype, acnumber)
select * from (
    select '人工智能是科技创新的下一个"超级风口"' as title,
           '业内普遍认为，人工智能正成为科技创新的下一个"超级风口"，产业生态加速成型。' as content,
           'admin' as author, '2021-09-05 09:20:31' as pubtime,
           '人工智能' as keyword, '' as note, 2 as newstype, 5 as acnumber
) t where not exists (select 1 from news where title = '人工智能是科技创新的下一个"超级风口"');
