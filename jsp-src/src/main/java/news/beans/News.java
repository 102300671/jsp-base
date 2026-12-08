package news.beans;

/**
 * 新闻实体 Bean（教材【程序 6.15】）。
 * 按 news 表结构定义私有属性及其 setter()/getter()。
 */
public class News implements java.io.Serializable {

    private Integer id;
    private String title;
    private String content;
    private String author;
    private String pubtime;
    private String keyword;
    private String note;
    private Integer newstype;
    private Integer acnumber;

    public News() {
    }

    public News(String title, String content, String author, String pubtime,
                String keyword, String note) {
        this.title = title;
        this.content = content;
        this.author = author;
        this.pubtime = pubtime;
        this.keyword = keyword;
        this.note = note;
    }

    public Integer getId() {
        return this.id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return this.content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getAuthor() {
        return this.author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getPubtime() {
        return this.pubtime;
    }

    public void setPubtime(String pubtime) {
        this.pubtime = pubtime;
    }

    public String getKeyword() {
        return this.keyword;
    }

    public void setKeyword(String keyword) {
        this.keyword = keyword;
    }

    public String getNote() {
        return this.note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public Integer getAcnumber() {
        return acnumber;
    }

    public void setAcnumber(Integer acnumber) {
        this.acnumber = acnumber;
    }

    public Integer getNewstype() {
        return newstype;
    }

    public void setNewstype(Integer newstype) {
        this.newstype = newstype;
    }
}