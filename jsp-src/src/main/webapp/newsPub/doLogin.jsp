<%@page language="java" contentType="text/html;charset=utf-8"%>
<!--1. 导入 JDBC API -->
<%@page import="java.sql.*" %>

<%
    request.setCharacterEncoding("utf-8");
    String uname =request.getParameter("username");
    String pwd =request.getParameter("password");

    Connection conn =null;
    ResultSet rs =null;
    Statement stmt =null;

    String sDBDriver ="com.mysql.cj.jdbc.Driver";
    String sConnStr ="jdbc:mysql://localhost:3306/newsdb?useUnicode=true&characterEncoding=utf-8";
    String username ="jianying";
    String password ="jianying";

    //2.装载驱动程序
    try {
        Class.forName(sDBDriver);
    }
    catch(ClassNotFoundException ex) {
        System.err.println(ex.getMessage());
    }

    try {
        //3.创建数据库连接
        conn =DriverManager.getConnection(sConnStr,username,password);

        //4.创建 Statement 对象
        stmt =conn.createStatement();

        //5.执行 SQL 语句
        String sql ="SELECT * FROM user WHERE username='"+uname+"' and password='"+pwd+"'";
        rs =stmt.executeQuery(sql);

        //6.处理结果
        if(rs !=null && rs.next()) {
            session.setAttribute("username",uname);
            response.sendRedirect("index.jsp");
        } else {
            response.sendRedirect("userLogin.jsp");
        }
    }catch(SQLException e1) {
        out.println(e1);
    }finally{
        //7.关闭连接
        conn.close();
    }
%>