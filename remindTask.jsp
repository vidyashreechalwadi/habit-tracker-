<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reminder Tasks</title>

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
    box-shadow:0 0 10px lightgray;
}

h2{
    text-align:center;
    color:#2c3e50;
    margin-bottom:20px;
}

.task{
    background:#f8f9fa;
    padding:15px;
    margin-top:15px;
    border-left:5px solid orange;
    border-radius:5px;
}

.back{
    display:inline-block;
    margin-top:20px;
    padding:10px 20px;
    background:#3498db;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

</style>

</head>

<body>

<div class="container">

<h2>Reminder Tasks</h2>

<%

try{

    Statement st=conn.createStatement();

    ResultSet rs=
    st.executeQuery(
    "SELECT * FROM tasks WHERE reminder_time IS NOT NULL"
    );

    boolean found=false;

    while(rs.next()){

        found=true;

%>

<div class="task">

<b>Task:</b>
<%=rs.getString("task_name")%>

<br><br>

<b>Sub Task:</b>
<%=rs.getString("sub_task")==null?"-":rs.getString("sub_task")%>

<br><br>

<b>Reminder Time:</b>
<%=rs.getString("reminder_time")%>

<br><br>

<b>Status:</b>
<%=rs.getString("status")==null?"Pending":rs.getString("status")%>

</div>

<%
    }

    if(!found){
%>

<p>No reminder tasks found.</p>

<%
    }

    rs.close();
    st.close();

}catch(Exception e){

    out.println("Error : "+e);

}
%>

<br>

<a href="dashboard.jsp" class="back">
Back to Dashboard
</a>

</div>

</body>
</html>