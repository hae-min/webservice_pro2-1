<%@ page contentType="text/html;charset=UTF-8" language="java" %>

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

  java.util.ArrayList<Post> posts = new java.util.ArrayList<>();
  posts.add(new Post(1, "홍길동", 23, "hong@test.com", "첫 글입니다", "JSP 연습 중입니다."));
  posts.add(new Post(2, "김철수", 30, "chul@test.com", "두 번째 글", "Mock 데이터 테스트!"));
  posts.add(new Post(3, "이영희", 27, "young@test.com", "세 번째 글", "내용 예시입니다."));

  int id = Integer.parseInt(request.getParameter("id"));
  Post target = null;

  for(Post p : posts){
    if(p.id == id){
      target = p;
      break;
    }
  }
%>

<html>
<head><title>수정하기
  <link rel="stylesheet" href="style.css">

</title></head>
<body>

<h2>수정하기</h2>

<form action="edit_ok.jsp" method="post">
  <input type="hidden" name="id" value="<%= target.id %>">

  이름: <input type="text" name="name" value="<%= target.name %>"><br><br>
  나이: <input type="number" name="age" value="<%= target.age %>"><br><br>
  이메일: <input type="email" name="email" value="<%= target.email %>"><br><br>
  제목: <input type="text" name="title" value="<%= target.title %>"><br><br>
  내용:<br>
  <textarea name="content"><%= target.content %></textarea><br><br>

  <button type="submit">수정 완료</button>
</form>

</body>
</html>