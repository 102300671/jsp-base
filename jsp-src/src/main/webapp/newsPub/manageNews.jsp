<%@page language="java" contentType="text/html;charset=utf-8"%>
<%@page import="java.util.*" %>
<%@page import="news.beans.News"%>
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
            <jsp:useBean id="newsDAO" class="news.beans.NewsDAO" scope="page" />
            <%
                ArrayList<News> newsList = newsDAO.getAllNews();
            %>
            <section class="news_list">
                <div class="top-bar">
                    <h1>新闻管理</h1>
                    <span style="margin-left:450px;">
                        <a href="addNews.jsp">发布新闻</a>
                    </span>
                </div>
                <div class="table">
                    <table class="listing" cellpadding="0" cellspacing="0">
                        <tr>
                            <th class="first" width="40">序号</th>
                            <th>新闻标题</th>
                            <th>发布时间</th>
                            <th>修改</th>
                            <th>删除</th>
                        </tr>
                        <%
                            News news = null;
                            for (int i = 0; i < newsList.size(); i++) {
                                news = newsList.get(i);
                        %>
                        <tr>
                            <td><%=i + 1%></td>
                            <td class="title">
                                <a href="dispNews.jsp?id=<%=news.getId()%>">
                                    <%=news.getTitle()%>
                                </a></td>
                            <td class="ntime"><%=news.getPubtime()%></td>
                            <td><a href="modiNews.jsp?id=<%=news.getId()%>">
                                    <img src="image/edit-icon.gif" width="16"
                                        height="16" alt="修改" />
                                </a></td>
                            <td><a href="daleteNews.jsp?id=<%=news.getId()%>">
                                    <img src="image/hr.gif"
                                        width="16" height="16" alt="删除" />
                                </a></td>
                        </tr>
                        <% }%>
                    </table>
                </div>
            </section>
        <!--main end -->
        </main>
        <div class="blank20"></div>
        <div class="blank10"></div>
    </div>
    <%@ include file="common/bottom.txt"%>
</body>
</html>