<%@page contentType="text/html;charset=utf-8"%>
<html>
<head>
    <title>page</title>
</head>
<body>
    <jsp:useBean id="obj" class="bean.Counter" scope="page" />
    page 中的当前计数是:<jsp:getProperty name="obj" property="counter" />
    <br>
</body>
</html>