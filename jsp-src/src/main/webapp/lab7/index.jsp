<%@ page contentType="text/html;charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <title>Lab7 数据库访问 索引</title>
    <style>
        body { font-family: "Microsoft YaHei", Arial, sans-serif; margin: 40px auto; max-width: 760px; line-height: 1.8; }
        h1 { color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 10px; }
        ol > li { margin: 14px 0; font-weight: bold; color: #2c3e50; }
        ul { list-style: none; padding-left: 24px; font-weight: normal; }
        li a { color: #3498db; text-decoration: none; }
        li a:hover { text-decoration: underline; }
        .desc { color: #7f8c8d; margin-left: 8px; font-size: 0.9em; }
        .back { color: #3498db; text-decoration: none; font-size: 0.9em; }
        .note { background: #fdf6e3; border-left: 3px solid #e2b93b; padding: 8px 12px; font-size: 0.9em; color: #6b5b2e; }
        code { background: #f2f3f5; padding: 1px 4px; border-radius: 3px; }
    </style>
</head>
<body>
    <p><a class="back" href="/jsp-base/">← 返回课程导航</a></p>
    <h1>Lab7 数据库访问 · 新闻发布系统</h1>
    <p>本章没有独立的 demo 目录，四个程序都写在上机4/5 建好的 <code>newsPub</code> 里：
        把用户注册、登录判断接到 MySQL 数据库，并新增查看所有用户的页面。</p>
    <ol>
        <li>注册写入数据库
            <ul>
                <li><a href="/jsp-base/newsPub/userRegister.jsp">userRegister.jsp</a><span class="desc">— 填写注册信息（沿用上机4）<b>← 从这里开始</b></span></li>
                <li>userVeriRegister.jsp<span class="desc">— 程序5.1：核对注册信息，追加隐藏表单提交到 doRegister.jsp</span></li>
                <li>doRegister.jsp<span class="desc">— 程序5.2：JDBC INSERT 把用户写入 user 表；由注册确认页提交进入，请勿直接访问（缺参数会插入一条空记录）</span></li>
            </ul>
        </li>
        <li>登录查数据库判断
            <ul>
                <li><a href="/jsp-base/newsPub/userLogin.jsp">userLogin.jsp</a><span class="desc">— 登录入口<b>← 从这里开始</b></span></li>
                <li>doLogin.jsp<span class="desc">— 程序5.3：JDBC SELECT 校验用户名密码，成功写 session 并进入首页</span></li>
            </ul>
        </li>
        <li>查看所有用户
            <ul>
                <li><a href="/jsp-base/newsPub/allUser.jsp">allUser.jsp</a><span class="desc">— 程序5.4：select * from user，表格列出序号/用户名/密码</span></li>
            </ul>
        </li>
    </ol>
    <p class="note">数据库需先建好：<code>mysql -u jianying -pjianying &lt; jsp-src/sql/newsdb.sql</code>
        （建 newsdb 库、user 表，并插入初始管理员 <code>admin</code> / <code>admin</code>）。
        本机 JDBC 连接串为 <code>jdbc:mysql://localhost:3306/newsdb</code>。</p>
</body>
</html>