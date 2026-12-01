package bean;

/**
 * JavaBean 示例（教材【程序 6.7】）。
 * 符合 JavaBean 规范：public 类、无参公共构造方法、私有属性 + 公共 getter。
 */
public class Counter {
    private int counter = 0;

    public String getCounter() {
        counter++;
        return "" + counter;
    }
}