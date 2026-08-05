<%@ page import="java.util.*" %>

<%

ArrayList<String> completed =
(ArrayList<String>)session.getAttribute("completed");

if(completed == null){
    completed = new ArrayList<String>();
}

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Completed Tasks</title>

<style>

body{
    font-family:Segoe UI;
    background:#052e16;
    color:white;
    padding:40px;
}

.container{
    width:600px;
    margin:auto;
    background:#14532d;
    padding:30px;
    border-radius:20px;
}

.task{
    background:#166534;
    padding:15px;
    margin-top:15px;
    border-radius:10px;
}

a{
    color:white;
}

</style>
</head>

<body>

<div class="container">

<h1>Completed Tasks</h1>

<%

for(String t : completed){

%>

<div class="task">
<%= t %>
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