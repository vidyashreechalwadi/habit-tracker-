<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Repeat Tasks</title>

<style>

body{
font-family:Arial;
background:#f4f6f9;
padding:30px;
}

.container{
max-width:800px;
margin:auto;
background:white;
padding:25px;
border-radius:10px;
box-shadow:0 0 10px #ccc;
}

.task{
background:#f8f9fa;
padding:15px;
margin-top:15px;
border-left:5px solid #3498db;
}

.back{
display:inline-block;
margin-top:20px;
padding:10px 20px;
background:#3498db;
color:white;
text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Repeat Tasks</h2>

<%

try{

Statement st=conn.createStatement();

ResultSet rs=
st.executeQuery(
"SELECT * FROM tasks WHERE repeat_type!='None'"
);

while(rs.next()){

%>

<div class="task">

<b>Task:</b>
<%=rs.getString("task_name")%>

<br><br>

<b>Sub Task:</b>
<%=rs.getString("sub_task")%>

<br><br>

<b>Repeat:</b>
<%=rs.getString("repeat_type")%>

<br><br>

<b>Reminder:</b>
<%=rs.getString("reminder_time")%>

</div>

<%
}

}catch(Exception e){

out.println("Error : "+e);

}
%>

<a href="dashboard.jsp" class="back">
Back to Dashboard
</a>

</div>

</body>
</html>