<%@ page contentType="text/html;charset=utf-8" %>
<html>
<head>
    <meta charset="utf-8">
    <title>Lab9 新闻模块 索引</title>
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
    <h1>Lab9 新闻模块开发 · JavaBean 实战</h1>
    <p>用第 6 章学到的 JavaBean，把猜数游戏重写一遍，并实现新闻模块的新闻管理、阅读、发布功能。</p>
    <ol>
        <li>猜数游戏 JavaBean 版（程序 6.13–6.14，对应教材 demo06）
            <ul>
                <li>GuessGame.java<span class="desc">— 程序6.13：把答案、次数、结果、提示语封装成 Bean</span></li>
                <li>guessNumber.jsp<span class="desc">— 程序6.14：scope="session" + setProperty "*" + getProperty</span></li>
                <li><a href="/jsp-base/lab8/demo06/guessNumber.jsp">→ 运行：guessNumber.jsp</a></li>
            </ul>
        </li>
        <li>新闻管理（程序 6.15–6.17）
            <ul>
                <li>News.java<span class="desc">— 程序6.15：新闻实体 Bean</span></li>
                <li>NewsDAO.java<span class="desc">— 程序6.16：getAllNews / insert / getByID / getNowStr（另补 increaseAc / getRelate / update / delete）</span></li>
                <li>manageNews.jsp<span class="desc">— 程序6.17：新闻管理列表</span></li>
                <li><a href="/jsp-base/newsPub/manageNews.jsp">→ 运行：manageNews.jsp</a></li>
            </ul>
        </li>
        <li>新闻发布（程序 6.18–6.21）
            <ul>
                <li>Newstype.java、NewstypeDAO.java<span class="desc">— 程序6.19–6.20：类别实体与类别查询</span></li>
                <li>addNews.jsp<span class="desc">— 程序6.18：发布表单（类别下拉框来自 newtype 表）</span></li>
                <li>doAddNews.jsp<span class="desc">— 程序6.21：setProperty "*" 后调用 newsDAO.insert(news)</span></li>
                <li><a href="/jsp-base/newsPub/addNews.jsp">→ 运行：addNews.jsp</a></li>
            </ul>
        </li>
        <li>新闻阅读（程序 6.22）
            <ul>
                <li>dispNews.jsp<span class="desc">— 按 id 取新闻、点击次数 +1、底部列同关键字的相关新闻</span></li>
                <li><a href="/jsp-base/newsPub/dispNews.jsp?id=1">→ 运行：dispNews.jsp（id=1）</a></li>
            </ul>
        </li>
    </ol>
    <p class="note">另外补了教材留给读者练习的"修改/删除"：<code>modiNews.jsp</code> + <code>doModiNews.jsp</code>、
        <code>daleteNews.jsp</code>（沿用教材里 manageNews 的链接名），管理页的图标链接现在都能用。
        数据库表与演示数据见 <code>jsp-src/sql/newsdb.sql</code>。</p>
</body>
</html>