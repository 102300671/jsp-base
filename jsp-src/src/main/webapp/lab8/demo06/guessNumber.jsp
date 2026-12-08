<%@page contentType="text/html;charset=UTF-8"%>
<HTML>
<BODY>
    <jsp:useBean id="gg" class="bean.GuessGame" scope="session" >
    </jsp:useBean>
    <jsp:setProperty name="gg" property="*"></jsp:setProperty>
    <%gg.doGuess();%>
    <jsp:getProperty name="gg" property="guessPrompt"></jsp:getProperty>
    <hr>
    <%if (gg.getGuessResult()==0) session.invalidate();%>
    <BR>
    <P>输入你所猜的数
    <FORM action="guessNumber.jsp" method="post">
        <INPUT type="text" name="guessAnswer" >
        <INPUT TYPE="submit" value="送出" name="submit">
    </FORM>
</BODY>
</HTML>