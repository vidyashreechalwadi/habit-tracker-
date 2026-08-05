<%@ page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="db.jsp"%>

<html>
<head>
<title>Create Task</title>
</head>

<body>

<h2>Create Habit Task</h2>

<form method="post">
Task Name:
<input type="text" name="taskName">

<br><br>

Sub Task:
<input type="text" name="subtask">

<br><br>

Repeat:
<select name="repeatType">
<option>Daily</option>
<option>Weekly</option>
<option>Monthly</option>
</select>

<br><br>

<input type="submit" value="Create Task">

</form>

<%
String task=request.getParameter("taskName");
String sub=request.getParameter("subtask");
String repeat=request.getParameter("repeatType");

if(task!=null){

PreparedStatement ps=
conn.prepareStatement(
"insert into tasks(task_name,sub_task,repeat_type) values(?,?,?)"
);

ps.setString(1,task);
ps.setString(2,sub);
ps.setString(3,repeat);

ps.executeUpdate();

out.println("Task Created Successfully");
}
%>

<br>
<a href="dashboard.jsp">Back Dashboard</a>

</body>
</html>