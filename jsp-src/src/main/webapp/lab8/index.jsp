<%@ page contentType="text/html;charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <title>Lab8 JavaBean 重构 索引</title>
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
        pre { background: #f7f7f7; padding: 10px 12px; border-radius: 6px; font-size: 0.85em; overflow-x: auto; }
    </style>
</head>
<body>
    <p><a class="back" href="/jsp-base/">← 返回课程导航</a></p>
    <h1>Lab8 重构程序功能 · JavaBean</h1>
    <p>把上机7 写在 JSP 里的 JDBC 代码抽成 JavaBean：数据访问公共类 + DAO，JSP 只负责调用。</p>
    <ol>
        <li>登录功能重构（程序 6.1–6.3，改写 <code>newsPub</code>）
            <ul>
                <li>DBGet.java<span class="desc">— 程序6.1：数据库访问公共类，getConnection() / closeConnection()</span></li>
                <li>UserDAO.java<span class="desc">— 程序6.2：用户表访问<b>接口</b>（与教材不同，见下方说明）</span></li>
                <li>UserDAOImpl.java<span class="desc">— 程序6.2：接口实现类，真正执行 JDBC 查询</span></li>
                <li>doLogin.jsp<span class="desc">— 程序6.3：用 &lt;jsp:useBean&gt; 取实现类，面向 UserDAO 接口调用</span></li>
                <li><a href="/jsp-base/newsPub/userLogin.jsp">→ 运行：用户登录页</a><span class="desc">（输入 admin / admin 或 user1 / 111）</span></li>
            </ul>
        </li>
        <li>JavaBean 使用示例（程序 6.7–6.8，对应教材 demo06）
            <ul>
                <li>Counter.java<span class="desc">— 程序6.7：标准 JavaBean，私有属性 counter + 公共 getter</span></li>
                <li>pageDemo.jsp<span class="desc">— 程序6.8：&lt;jsp:useBean scope="page"&gt; + &lt;jsp:getProperty&gt;</span></li>
                <li><a href="/jsp-base/lab8/demo06/pageDemo.jsp">→ 运行：pageDemo.jsp</a><span class="desc">（显示"page 中的当前计数是:1"，刷新仍为 1）</span></li>
            </ul>
        </li>
    </ol>
    <p class="note">本章按老师要求把 <code>UserDAO</code> 改成<b>接口与实现分离</b>（教材是单个类）：</p>
    <pre>news.beans.UserDAO      ← 接口，只声明 queryByNamePwd(String, String)
news.beans.UserDAOImpl  ← 实现类，封装 JDBC 细节
news.beans.DBGet        ← 连接管理，两者共用</pre>
    <p>JSP 里通过 <code>&lt;jsp:useBean&gt;</code> 拿到实现类，再赋给接口类型变量使用，调用方不依赖具体实现。</p>
</body>
</html>