<%--
  Created by IntelliJ IDEA.
  User: Park Haemin
  Date: 25. 11. 15.
--%>

<%
  class Post {
    int id;
    String name;
    int age;
    String email;
    String title;
    String content;

    Post(int id, String name, int age, String email, String title, String content) {
      this.id = id;
      this.name = name;
      this.age = age;
      this.email = email;
      this.title = title;
      this.content = content;
    }
  }

  // Mock data (DB 대신 사용하는 가짜 데이터)
  java.util.ArrayList<Post> posts = new java.util.ArrayList<>();

  posts.add(new Post(1, "홍길동", 23, "hong@test.com", "첫 글입니다", "JSP 연습 중입니다."));
  posts.add(new Post(2, "김철수", 30, "chul@test.com", "두 번째 글", "Mock 데이터 테스트!"));
  posts.add(new Post(3, "이영희", 27, "young@test.com", "세 번째 글", "내용 예시입니다."));
%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>게시판 목록</title>
  <link rel="stylesheet" href="style.css">

</head>
<body>

<h2>게시판 목록</h2>

<a href="write.html">새 글 작성</a>

<table border="1" cellpadding="10">
  <tr>
    <th>ID</th>
    <th>제목</th>
    <th>작성자</th>
    <th>이메일</th>
  </tr>

  <%
    for(Post p : posts){
  %>
  <tr>
    <td><%= p.id %></td>
    <td><a href="view.jsp?id=<%= p.id %>"><%= p.title %></a></td>
    <td><%= p.name %></td>
    <td><%= p.email %></td>
  </tr>
  <%
    }
  %>

</table>

</body>
</html>