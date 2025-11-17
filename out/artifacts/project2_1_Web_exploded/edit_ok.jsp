<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head><title>수정 완료
</title>
  <link rel="stylesheet" href="style.css">

</head>
<body>

<h2>수정 완료</h2>

ID: <%= request.getParameter("id") %><br>
이름: <%= request.getParameter("name") %><br>
나이: <%= request.getParameter("age") %><br>
이메일: <%= request.getParameter("email") %><br>
제목: <%= request.getParameter("title") %><br>
내용:<br>
<pre><%= request.getParameter("content") %></pre>

<br>
<a href="list.jsp">목록으로</a>

</body>
</html>
