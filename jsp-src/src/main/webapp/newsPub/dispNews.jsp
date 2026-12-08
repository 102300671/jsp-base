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
            <jsp:useBean id="newsDAO" class="news.beans.NewsDAO" scope="page"/>
            <%
                String id = request.getParameter("id");
                newsDAO.increaseAc(id);
                News news = newsDAO.getByID(id);
                if (news == null) {
                    response.sendRedirect("manageNews.jsp");
                    return;
                }
            %>
            <article>
                <h1><%=news.getTitle()%></h1>
                <div class="news_time">
                    <span class="left-t"><%=news.getPubtime()%></span>
                    <span class="right-t">(单击: <%=news.getAcnumber()%>)
                        <img src="image/1.png"/>
                        <a href="#">查看评论</a>
                    </span>
                    <div class="clear"></div>
                </div>
                <!--正文 start-->
                <div class="left_zw" style="position:relative">
                    <%=news.getContent()%>
                </div>
                <!--相关新闻-->
                <div class="div624 border-top-darshd">
                    <h4 class="padding-left20" style="margin-top:0px;
                        color: rgb(30, 80, 162);">
                        <img src="image/titlebg2.gif"/>&nbsp;&nbsp;相关新闻：
                    </h4>
                    <ul class="padding-left20" style="margin-top:-20px;">
                    <%
                        ArrayList<News> relateNews = newsDAO.getRelate(id);
                        for (int i = 0; i < relateNews.size(); i++) {
                            News rnews = relateNews.get(i);
                    %>
                        <li>.<a href="dispNews.jsp?id=<%=rnews.getId()%>"><%=rnews.getTitle()%></a></li>
                    <% }%>
                    </ul>
                </div>
                <!--相关新闻结束-->
            </article>
        <!--main end -->
        </main>
        <div class="blank20"></div>
        <div class="blank10"></div>
    </div>
    <%@ include file="common/bottom.txt"%>
</body>
</html>