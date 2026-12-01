package news.beans;

import java.sql.*;

/**
 * 数据库访问公共类（教材【程序 6.1】）。
 * 封装创建连接 getConnection() 与断开连接 closeConnection()。
 */
public class DBGet {
    static String sDBDriver = "com.mysql.cj.jdbc.Driver";
    static String sConnStr = "jdbc:mysql://localhost:3306/newsdb?useUnicode=true&characterEncoding=utf-8";
    static String username = "jianying";
    static String password = "jianying";

    //返回 Connection 对象
    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName(sDBDriver);
            conn = DriverManager.getConnection(sConnStr, username, password);
        } catch (ClassNotFoundException ex) {
            System.out.println(ex.getMessage());
        } catch (SQLException ex) {
            System.out.println(ex.getMessage() + "dbget");
        }
        return conn;
    }

    //断开 Connection 对象
    public static void closeConnection(Connection conn) {
        try {
            if (conn != null) {
                conn.close();
            }
        } catch (SQLException ex) {
            System.out.println(ex.getMessage());
        }
    }
}