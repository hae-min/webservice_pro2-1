<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Form Test</title>
    <link rel="stylesheet" href="style.css">

</head>
<body>

<h2>Form Test(5개 요소)</h2>

<form action="form_ok.jsp" method="post">
    이름: <input type="text" name="name"> <br><br>
    나이: <input type="number" name="age"> <br><br>
    이메일: <input type="email" name="email"> <br><br>
    제목: <input type="text" name="title"> <br><br>
    내용: <textarea name="content"></textarea> <br><br>

    <button type="submit">저장</button>
</form>

</body>
</html>