<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>To-Do List Home</title>

<style>
body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #74ebd5, #9face6);
}

.container{
    width:450px;
    margin:80px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
    text-align:center;
}

h1{
    color:#333;
    margin-bottom:10px;
}

h3{
    color:#666;
    margin-bottom:25px;
}

.btn{
    display:block;
    width:100%;
    padding:14px;
    margin:12px 0;
    text-decoration:none;
    color:white;
    font-size:16px;
    font-weight:bold;
    border-radius:10px;
    transition:0.3s;
}

.btn1{ background:#3498db; }
.btn2{ background:#2ecc71; }
.btn3{ background:#9b59b6; }
.btn4{ background:#e74c3c; }

.btn:hover{
    transform:scale(1.03);
    opacity:0.9;
}
</style>

</head>
<body>

<div class="container">

    <h1>📝 To-Do List</h1>
    <h3>Add Task</h3>

    <a href="addTask.jsp" class="btn btn1">1. Add Task by Model</a>

    <a href="MMT.jsp" class="btn btn2">2. Add Task by ModelMap</a>

    <a href="AddMVTask.jsp" class="btn btn3">3. Add Task by ModelAndView</a>

    

</div>

</body>
</html>