package news.beans;

import java.sql.*;

/**
 * UserDAO 接口的实现类：封装用户表的具体 JDBC 访问（教材【程序 6.2】的逻辑本体）。
 */
public class UserDAOImpl implements UserDAO {

    @Override
    public boolean queryByNamePwd(String uName, String up) {
        boolean result = false;
        Connection conn = null;
        ResultSet rs = null;
        Statement stmt = null;
        try {
            conn = DBGet.getConnection();
            stmt = conn.createStatement();
            String sql = "select * from user where username='" + uName
                    + "' and password ='" + up + "'";
            rs = stmt.executeQuery(sql);
            if (rs != null && rs.next()) {
                result = true;
            }
        } catch (SQLException e1) {
            System.out.println(e1 + "dao");
        } finally {
            DBGet.closeConnection(conn);
        }
        return result;
    }
}