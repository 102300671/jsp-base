<%@page language="java" contentType="text/html;charset=utf-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>新闻发布系统 V3</title>
    <meta charset="utf-8">
    <link rel="stylesheet" type="text/css" href="css/main.css">
</head>
<body>
    <jsp:include page="common/top.jsp" />
    <div id="content">
        <aside>
            <jsp:include page="common/left.jsp" />
        </aside>
        <main>
        <!--main begin -->
            <section class="inputform">
                <div class="top-bar">
                    <h1>操作提示</h1>
                </div>
                <br/>
                <%
                    request.setCharacterEncoding("utf-8");
                %>
                <jsp:useBean id="newsDAO" class="news.beans.NewsDAO" scope="page" />
                <jsp:useBean id="news" class="news.beans.News" scope="page" />
                <jsp:setProperty name="news" property="*" />
                <%
                    if (newsDAO.update(news)) {
                        out.println("新闻修改成功,单击返回<a href='manageNews.jsp'>"
                                + "新闻管理页面</a>");
                    } else {
                        out.println("新闻修改失败,请联系管理员!");
                    }
                %>
            </section>
        <!--main end -->
        </main>
        <div class="blank20"></div>
        <div class="blank10"></div>
    </div>
    <%@ include file="common/bottom.txt"%>
</body>
</html>