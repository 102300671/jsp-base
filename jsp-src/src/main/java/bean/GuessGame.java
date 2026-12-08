package bean;

import java.util.*;

/**
 * 猜数游戏 JavaBean（教材【程序 6.13】）。
 * 把 4.3.3 节分散在多个 JSP 里的逻辑与数据封装到一个 Bean 中。
 */
public class GuessGame {
    private int answer;
    private int guessAnswer;
    private int guessCounter;
    private int guessResult;
    private String guessPrompt;

    public GuessGame() {
        answer = Math.abs(new Random().nextInt() % 100) + 1;
        guessCounter = 0;
        guessResult = 9;        //大于 1,小于 -1,等于 0,初值 9
    }

    //setter()方法、getter()方法
    public int getAnswer() {
        return answer;
    }

    public void setAnswer(int answer) {
        this.answer = answer;
    }

    public int getGuessAnswer() {
        return guessAnswer;
    }

    public void setGuessAnswer(int guessAnswer) {
        this.guessAnswer = guessAnswer;
    }

    public int getGuessCounter() {
        return guessCounter;
    }

    public void setGuessCounter(int guessCounter) {
        this.guessCounter = guessCounter;
    }

    public int getGuessResult() {
        return guessResult;
    }

    public void setGuessResult(int guessResult) {
        this.guessResult = guessResult;
    }

    public String getGuessPrompt() {
        return guessPrompt;
    }

    public void setGuessPrompt(String guessPrompt) {
        this.guessPrompt = guessPrompt;
    }

    public void doGuess() {
        guessCounter++;
        // 教材原文是 guessCounter==0，但构造器把计数初始化为 0 且此处已自增，
        // 该条件永远不成立（欢迎语永远不会出现）；改为 ==1 才与教材图 6.4 的运行效果一致
        if (guessCounter == 1) {
            guessPrompt = "欢迎参加猜数游戏!<p>随机分给了你一个 1 到 100 之间的数!";
        } else if (guessAnswer > answer) {
            guessPrompt = "所猜的数比实际的数大.";
            guessResult = 1;
        } else if (guessAnswer < answer) {
            guessPrompt = "所猜的数比实际的数小.";
            guessResult = -1;
        } else {
            guessPrompt = "恭喜你,答对了!<br>你猜了" + guessCounter +
                    "次。<br>所猜的数是" + answer;
            guessResult = 0;
        }
    }
}