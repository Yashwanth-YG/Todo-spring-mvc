<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,com.pentagon.Task" %>

<html>
<head>
<title>Task List</title>
<style>
body{
    font-family:Arial;
    background:#f2f2f2;
    text-align:center;
}
table{
    margin:auto;
    border-collapse:collapse;
    background:white;
}
th,td{
    padding:10px;
    border:1px solid black;
}
th{
    background:#3498db;
    color:white;
}
a{
    text-decoration:none;
    padding:10px;
    background:green;
    color:white;
    border-radius:5px;
}
</style>
</head>

<body>

<h2>To-Do Task List</h2>

<a href="add.jsp">Add New Task</a>

<br><br>

<table>

<tr>
<th>ID</th>
<th>Title</th>
<th>Description</th>
</tr>

<%
List<Task> list = (List<Task>)request.getAttribute("tasks");

if(list != null){
	   for(Task t : list){
	%>

	<tr>
	<td><%= t.getId() %></td>
	<td><%= t.getName() %></td>
	<td><%= t.getDescription() %></td>
	
	 
	</tr>
	
         
	

	<%
	   }
	}

%>

</table>
<br>

<a href="delTask.jsp"> 
            <button style="background:red;color:white;padding:5px;border:none;">
                Delete
            </button>
        </a>
    

</body>
</html>