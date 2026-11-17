<%@page language="java" contentType="text/html;charset=utf-8"%>
<!--1. 导入 JDBC API -->
<%@page import="java.sql.*"%>
<html>
    <head>
        <title>新闻发布系统</title>
    </head>

    <body>
        <h3>所有用户</h3>
        <table border="1">
            <tr>
                <th>序号</th>
                <th>用户名</th>
                <th>密码</th>
            </tr>
        <%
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
            } catch (ClassNotFoundException ex) {
                System.err.println(ex.getMessage());
            }

            try {
                //3.创建数据库连接
                conn =DriverManager.getConnection(sConnStr, username, password);

                //4.创建 Statement 对象
                stmt =conn.createStatement();

                //5.执行 SQL 语句
                String sql ="select * from user";
                rs =stmt.executeQuery(sql);

                //6.处理结果
                if (rs !=null) {
                    int count =0;
                    while (rs.next()) {
                        count++;
                        String uname =rs.getString("username");
                        String pwd =rs.getString("password");
        %>
                        <tr>
                            <td><%=count%></td>
                            <td><%=uname%></td>
                            <td><%=pwd%></td>
                        </tr>
        <%
                    }
                }
            } catch (SQLException e1) {
                out.println(e1);
            } finally {
                //7.关闭连接
                conn.close();
            }
        %>
        </table>
    </body>
</html>