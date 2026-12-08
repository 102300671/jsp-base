<%@page language="java" contentType="text/html;charset=utf-8"%>
<%@page import="java.util.*" %>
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
            <jsp:useBean id="newstypeDAO" class="news.beans.NewstypeDAO" scope="page"/>
            <%
                ArrayList<Newstype> newstypeList = newstypeDAO.getAllNewstype();
            %>
            <section class="inputform">
                <div class="top-bar">
                    <h1>新闻发布</h1>
                </div>
                <form action="doAddNews.jsp" method="post">
                    <input type="hidden" name="author"
                        value="<%=session.getAttribute("username")%>"></input><br/>
                    标题：<input type="text" name="title" id="title">
                    <br/><br/>
                    类别：
                    <select name="newstype">
                    <%
                        for (Newstype newstype : newstypeList) {
                    %>
                        <option value="<%=newstype.getId()%>">
                            <%=newstype.getNewstype()%>
                        </option>
                    <% } %>
                    </select>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    关键字：<input type="text"
                        name="keyword" id="keyword"><br/><br/>
                    内容：
                    <textarea name="content" cols="25" rows="5">
                    </textarea><br/><br/>
                    <input type="submit" value="发布"></input>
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