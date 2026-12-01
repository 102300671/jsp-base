<%@page contentType="text/html;charset=UTF-8"%>
<jsp:useBean id="userDAOImpl" class="news.beans.UserDAOImpl" scope="page" />
<%
    String uName =request.getParameter("username");
    String pwd =request.getParameter("password");

    //接口与实现分离：JSP 只依赖 UserDAO 接口，具体实现由 UserDAOImpl 提供
    news.beans.UserDAO userDAO = userDAOImpl;

    if (userDAO.queryByNamePwd(uName, pwd)) {
        session.setAttribute("username", uName);
        response.sendRedirect("index.jsp");
    } else {
        response.sendRedirect("userLogin.jsp");
    }
%>