<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%

  // list.jsp와 동일한 Mock Data 다시 선언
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
<head><title>상세 보기</title>
  <link rel="stylesheet" href="style.css">

</head>
<body>

<h2>상세 보기</h2>

ID: <%= target.id %><br>
이름: <%= target.name %><br>
나이: <%= target.age %><br>
이메일: <%= target.email %><br>
제목: <%= target.title %><br>
내용:<br>
<pre><%= target.content %></pre>

<br>
<a href="list.jsp">목록으로</a> |
<a href="edit.jsp?id=<%= target.id %>">수정</a> |
<a href="delete_ok.jsp?id=<%= target.id %>">삭제</a>

</body>
</html>