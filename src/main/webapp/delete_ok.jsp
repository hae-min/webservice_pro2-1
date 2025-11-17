<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head><title>삭제 완료</title>
  <link rel="stylesheet" href="style.css">

</head>
<body>

<h2>삭제 완료</h2>

삭제된 글 ID: <%= request.getParameter("id") %><br><br>

<a href="list.jsp">목록으로</a>

</body>
</html>
