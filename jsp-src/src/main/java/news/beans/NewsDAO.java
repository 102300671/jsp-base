package news.beans;

import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

/**
 * 新闻数据表访问类（教材【程序 6.16】）。
 * 业务 Bean：查询全部新闻、插入新闻、按 ID 查询新闻。
 */
public class NewsDAO {

    /**
     * 查询所有新闻
     */
    public ArrayList<News> getAllNews() {
        News news = null;
        ArrayList<News> newsList = new ArrayList<News>();

        Connection conn = null;
        ResultSet rs = null;
        Statement stmt = null;
        try {
            conn = DBGet.getConnection();
            stmt = conn.createStatement();
            String sql = "SELECT * from news";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setAuthor(rs.getString("author"));
                news.setPubtime(rs.getString("pubtime"));
                news.setKeyword(rs.getString("keyword"));
                news.setAcnumber(rs.getInt("acnumber"));

                newsList.add(news);
            }
        } catch (SQLException e1) {
            System.out.println(e1 + "dao");
        } finally {
            DBGet.closeConnection(conn);
        }
        return newsList;
    }

    /**
     * 插入一条新闻
     */
    public boolean insert(News news) {
        boolean result = false;
        int n = 0;
        news.setPubtime(getNowStr());

        Connection conn = null;
        Statement stmt = null;
        try {
            conn = DBGet.getConnection();
            stmt = conn.createStatement();
            String sql = "insert into news (title, content, author,pubtime, keyword, newstype) "
                    + "values ('"
                    + news.getTitle()
                    + "','"
                    + news.getContent()
                    + "','"
                    + news.getAuthor()
                    + "','"
                    + news.getPubtime()
                    + "','"
                    + news.getKeyword()
                    + "',"
                    + news.getNewstype()
                    + ")";
            n = stmt.executeUpdate(sql);
        } catch (SQLException e1) {
            System.out.println(e1 + "dao");
        } finally {
            DBGet.closeConnection(conn);
        }
        if (n > 0) {
            result = true;
        }
        return result;
    }

    /**
     * 以 yyyy-MM-dd HH:mm:ss 格式返回当前时间字符串
     */
    static public String getNowStr() {
        String resultStr = null;
        String pattern = "yyyy-MM-dd HH:mm:ss";
        Date date = new Date();
        SimpleDateFormat sdf = new SimpleDateFormat(pattern);
        try {
            resultStr = sdf.format(date);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return resultStr;
    }

    /**
     * 根据 ID 查询指定新闻
     */
    public News getByID(String id) {
        News news = null;
        Connection conn = null;
        ResultSet rs = null;
        Statement stmt = null;
        try {
            conn = DBGet.getConnection();
            stmt = conn.createStatement();
            String sql = "SELECT * from news where id=" + id;
            rs = stmt.executeQuery(sql);
            if (rs.next()) {
                news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setAuthor(rs.getString("author"));
                news.setPubtime(rs.getString("pubtime"));
                news.setKeyword(rs.getString("keyword"));
                news.setAcnumber(rs.getInt("acnumber"));
                news.setNewstype(rs.getInt("newstype"));
            }
        } catch (SQLException e1) {
            System.out.println(e1 + "dao");
        } finally {
            DBGet.closeConnection(conn);
        }
        return news;
    }
}