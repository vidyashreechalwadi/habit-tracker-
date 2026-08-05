<%@ page import="java.util.*" %>

<%
ArrayList<String> tasks =
(ArrayList<String>)session.getAttribute("tasks");

if(tasks == null){
    tasks = new ArrayList<String>();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Tasks</title>

<style>

body{
    font-family:Segoe UI;
    background:
    linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.6)),
    url('https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=1600');

    background-size:cover;
    color:white;
    padding:40px;
}

.container{
    max-width:700px;
    margin:auto;
    background:rgba(255,255,255,0.15);
    padding:30px;
    border-radius:20px;
    backdrop-filter:blur(12px);
}

.task{
    background:rgba(255,255,255,0.1);
    padding:15px;
    margin-top:15px;
    border-radius:10px;
}

a{
    color:white;
    text-decoration:none;
}

</style>
</head>

<body>

<div class="container">

<h1>All Tasks</h1>

<%
for(String t : tasks){
%>

<div class="task">
<%= t %>
</div>

<%
}
%>

<br>

<a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>