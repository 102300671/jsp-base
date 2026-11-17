<%@page language="java" contentType="text/html;charset=utf-8"
    pageEncoding="utf-8"%>
<!--1. 导入 JDBC API -->
<%@page import="java.sql.*" %>

<%request.setCharacterEncoding("utf-8");

    String uname =request.getParameter("username");
    String pwd =request.getParameter("password");
    String gender =request.getParameter("gender");
    String resume =request.getParameter("resume");

    Connection conn =null;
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
        String sql="INSERT INTO user VALUES (null,'"+uname+"','"+
                pwd+"','"+gender+"','"+resume+"')";
        int result =stmt.executeUpdate(sql);

        //6.处理结果
        if(result ==1){
            out.println("用户注册成功,请登录使用。");
        }else{
            out.println("用户注册失败,请联系管理员!");
        }
        out.println("<a href='userLogin.jsp'>登录</a>");
    }
    catch(SQLException e1) { out.println(e1); }
    finally{
        //7.关闭连接
        conn.close();
    }
%>