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
    <p>用第 6 章学到的 JavaBean，把猜数游戏重写一遍，并开发新闻模块的新闻管理与新闻阅读。</p>
    <ol>
        <li>猜数游戏 JavaBean 版（程序 6.13–6.14，对应教材 demo06）
            <ul>
                <li>GuessGame.java<span class="desc">— 程序6.13：把答案、次数、结果、提示语封装成 Bean</span></li>
                <li>guessNumber.jsp<span class="desc">— 程序6.14：scope="session" + setProperty "*" + getProperty</span></li>
                <li><a href="/jsp-base/lab8/demo06/guessNumber.jsp">→ 运行：guessNumber.jsp</a><span class="desc">（输入数字点"送出"；猜中后计数清零，可再玩）</span></li>
            </ul>
        </li>
        <li>新闻模块（程序 6.15–6.17，改写 newsPub）
            <ul>
                <li>News.java<span class="desc">— 程序6.15：新闻实体 Bean，对应 news 表字段</span></li>
                <li>NewsDAO.java<span class="desc">— 程序6.16：getAllNews() / insert() / getByID() / getNowStr()</span></li>
                <li>manageNews.jsp<span class="desc">— 程序6.17：新闻管理页，表格列出标题、发布时间及修改/删除链接</span></li>
                <li><a href="/jsp-base/newsPub/manageNews.jsp">→ 运行：manageNews.jsp</a></li>
            </ul>
        </li>
    </ol>
    <p class="note">程序 6.18–6.22（发布/阅读/修改/删除新闻、NewsType）为选做，本页未实现；
        因此 manageNews.jsp 里的"发布新闻 / 修改 / 删除 / 标题链接"暂时指向尚未创建的页面。
        数据库表见 <code>jsp-src/sql/newsdb.sql</code>（news、newtype 及演示数据）。</p>
</body>
</html>