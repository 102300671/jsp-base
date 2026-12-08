package news.beans;

/**
 * 新闻类别实体 Bean（教材【程序 6.19】）。
 */
public class Newstype implements java.io.Serializable {

    private Integer id;
    private String newtype;

    public Newstype() {
    }

    public Integer getId() {
        return this.id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getNewstype() {
        return newtype;
    }

    public void setNewstype(String newstype) {
        this.newtype = newstype;
    }
}