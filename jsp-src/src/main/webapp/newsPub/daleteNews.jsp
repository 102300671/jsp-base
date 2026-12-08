<%@page language="java" contentType="text/html;charset=utf-8"%>
<%
    // 删除指定新闻后回到新闻管理页（教材把删除作为练习，此处补一个最简实现）
    request.setCharacterEncoding("utf-8");
%>
<jsp:useBean id="newsDAO" class="news.beans.NewsDAO" scope="page" />
<%
    String id = request.getParameter("id");
    if (id != null && !"".equals(id)) {
        newsDAO.delete(id);
    }
    response.sendRedirect("manageNews.jsp");
%>