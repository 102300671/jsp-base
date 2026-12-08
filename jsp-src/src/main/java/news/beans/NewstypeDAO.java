package news.beans;

import java.sql.*;
import java.util.ArrayList;

/**
 * 新闻类别数据表访问类（教材【程序 6.20】）。
 */
public class NewstypeDAO {

    public ArrayList<Newstype> getAllNewstype() {
        Newstype newstype = null;
        ArrayList<Newstype> newstypeList = new ArrayList<Newstype>();

        Connection conn = null;
        ResultSet rs = null;
        Statement stmt = null;
        try {
            conn = DBGet.getConnection();
            stmt = conn.createStatement();
            String sql = "SELECT * from newtype";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                newstype = new Newstype();
                newstype.setId(rs.getInt("id"));
                newstype.setNewstype(rs.getString("newtype"));
                newstypeList.add(newstype);
            }
        } catch (SQLException e1) {
            System.out.println(e1 + "dao");
        } finally {
            DBGet.closeConnection(conn);
        }
        return newstypeList;
    }
}