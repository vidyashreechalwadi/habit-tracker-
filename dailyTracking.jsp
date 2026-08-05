<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if(request.getParameter("id") != null){

    int id = Integer.parseInt(request.getParameter("id"));

    PreparedStatement ps =
    conn.prepareStatement(
    "UPDATE tasks SET status='Completed' WHERE id=?"
    );

    ps.setInt(1,id);
    ps.executeUpdate();

    ps.close();

    response.sendRedirect("dailyTracking.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Daily Tracking</title>

<style>

body{
    font-family:Arial,sans-serif;
    background:white;
    margin:0;
    padding:30px;
}

.container{
    max-width:800px;
    margin:auto;
}

h1{
    text-align:center;
    color:#333;
}

.task{
    border:1px solid #ddd;
    padding:15px;
    margin-top:15px;
    border-radius:8px;
}

.task h3{
    margin:0;
    color:#333;
}

.task p{
    color:#666;
}

button{
    background:#28a745;
    color:white;
    border:none;
    padding:10px 15px;
    border-radius:5px;
    cursor:pointer;
}

button:hover{
    background:#218838;
}

.back{
    display:inline-block;
    margin-top:20px;
    text-decoration:none;
    background:#333;
    color:white;
    padding:10px 15px;
    border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h1>Daily Task Tracking</h1>

<%
try{

Statement st = conn.createStatement();

ResultSet rs =
st.executeQuery(
"SELECT * FROM tasks WHERE status IS NULL OR status='Pending'"
);

boolean found=false;

while(rs.next()){

found=true;
%>

<div class="task">

<h3><%= rs.getString("task_name") %></h3>

<p>
Sub Task:
<%= rs.getString("sub_task") == null ? "-" : rs.getString("sub_task") %>
</p>

<p>
Reminder:
<%= rs.getString("reminder_time") == null ? "-" : rs.getString("reminder_time") %>
</p>

<form method="post">

<input
type="hidden"
name="id"
value="<%= rs.getInt("id") %>">

<button type="submit">
Mark Completed
</button>

</form>

</div>

<%
}

if(!found){
%>

<p style="text-align:center;">
No Pending Tasks Found
</p>

<%
}

rs.close();
st.close();

}catch(Exception e){

out.println("Error : " + e.getMessage());

}
%>

<br>

<a href="dashboard.jsp" class="back">
Back to Dashboard
</a>

</div>

</body>
</html>