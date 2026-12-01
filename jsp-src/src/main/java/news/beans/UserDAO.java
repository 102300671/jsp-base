package news.beans;

/**
 * 用户数据表访问接口（教材【程序 6.2】的改造版）。
 *
 * 与教材的区别：教材把查询逻辑直接写在 UserDAO 这个类里；
 * 这里按"接口与实现分离"拆成两部分：
 *   - UserDAO        接口，只声明对用户表的操作（调用方面向接口编程）
 *   - UserDAOImpl    实现类，封装 JDBC 细节（日后换实现不影响调用方）
 */
public interface UserDAO {

    /**
     * 根据用户名与密码查询用户表中是否存在指定用户。
     *
     * @param uName 用户名
     * @param up    密码
     * @return 存在返回 true，否则 false
     */
    boolean queryByNamePwd(String uName, String up);
}