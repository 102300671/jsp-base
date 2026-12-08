<%@page language="java" contentType="text/html;charset=utf-8"%>
<%@page import="java.util.*" %>
<%@page import="news.beans.News"%>
<%@page import="news.beans.Newstype"%>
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
            <jsp:useBean id="newstypeDAO" class="news.beans.NewstypeDAO" scope="page"/>
            <%
                String id = request.getParameter("id");
                News news = newsDAO.getByID(id);
                if (news == null) {
                    response.sendRedirect("manageNews.jsp");
                    return;
                }
                ArrayList<Newstype> newstypeList = newstypeDAO.getAllNewstype();
            %>
            <section class="inputform">
                <div class="top-bar">
                    <h1>新闻修改</h1>
                </div>
                <form action="doModiNews.jsp" method="post">
                    <input type="hidden" name="id" value="<%=news.getId()%>"></input><br/>
                    标题：<input type="text" name="title" id="title"
                        value="<%=news.getTitle()%>">
                    <br/><br/>
                    类别：
                    <select name="newstype">
                    <%
                        for (Newstype newstype : newstypeList) {
                            String selected = news.getNewstype() != null
                                    && newstype.getId().equals(news.getNewstype()) ? " selected" : "";
                    %>
                        <option value="<%=newstype.getId()%>"<%=selected%>>
                            <%=newstype.getNewstype()%>
                        </option>
                    <% } %>
                    </select>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    关键字：<input type="text" name="keyword" id="keyword"
                        value="<%=news.getKeyword() == null ? "" : news.getKeyword()%>"><br/><br/>
                    内容：
                    <textarea name="content" cols="25" rows="5"><%=news.getContent()%></textarea>
                    <br/><br/>
                    <input type="submit" value="保存"></input>
                    <a href="manageNews.jsp">返回</a>
                </form>
            </section>
        <!--main end -->
        </main>
        <div class="blank20"></div>
        <div class="blank10"></div>
    </div>
    <%@ include file="common/bottom.txt"%>
</body>
</html>