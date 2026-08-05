<%@ page import="java.util.*" %>

<%

ArrayList<String> completed =
(ArrayList<String>)session.getAttribute("completed");

if(completed == null){
    completed = new ArrayList<String>();
}

ArrayList<String> tasks =
(ArrayList<String>)session.getAttribute("tasks");

if(tasks == null){
    tasks = new ArrayList<String>();
}

if(request.getParameter("done") != null){

    String task =
    request.getParameter("done");

    if(!completed.contains(task)){

        completed.add(task);

        session.setAttribute("completed",completed);
    }
}

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Task</title>

<style>

body{
    font-family:Segoe UI;
    background:#06121e;
    color:white;
    padding:40px;
}

.container{
    width:600px;
    margin:auto;
    background:#0f1f33;
    padding:30px;
    border-radius:20px;
}

.task{
    background:#17324f;
    padding:15px;
    margin-top:15px;
    border-radius:10px;
}

button{
    margin-top:10px;
    padding:10px 20px;
    background:#22c55e;
    color:white;
    border:none;
}

a{
    color:white;
}

</style>
</head>

<body>

<div class="container">

<h1>Update Task Status</h1>

<%

for(String t : tasks){

%>

<div class="task">

<form method="post">

<input type="hidden"
name="done"
value="<%= t %>">

<%= t %>

<br><br>

<button type="submit">
Mark Completed
</button>

</form>

</div>

<%
}
%>

<br>

<a href="dashboard.jsp">
Back to Dashboard
</a>

</div>

</body>
</html>