<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
String msg="";

if(request.getParameter("update")!=null){

    try{

        int id=Integer.parseInt(request.getParameter("id"));
        String task=request.getParameter("task");
        String subtask=request.getParameter("subtask");

        PreparedStatement ps=
        conn.prepareStatement(
        "UPDATE tasks SET task_name=?, sub_task=? WHERE id=?"
        );

        ps.setString(1,task);
        ps.setString(2,subtask);
        ps.setInt(3,id);

        ps.executeUpdate();

        msg="Task Updated Successfully";

    }catch(Exception e){

        msg=e.toString();

    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Task</title>

<style>

body{
    font-family:Arial,sans-serif;
    background:#f4f6f9;
    padding:30px;
}

.container{
    width:700px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px lightgray;
}

.task{
    background:#f8f9fa;
    padding:15px;
    margin-top:15px;
    border-left:5px solid #3498db;
}

input{
    width:100%;
    padding:10px;
    margin-top:8px;
    margin-bottom:10px;
}

button{
    background:#3498db;
    color:white;
    border:none;
    padding:10px 20px;
    cursor:pointer;
}

.back{
    display:inline-block;
    margin-top:20px;
    text-decoration:none;
    background:#2c3e50;
    color:white;
    padding:10px 20px;
}

.msg{
    color:green;
    margin-bottom:15px;
}

</style>
</head>

<body>

<div class="container">

<h2>Edit Tasks</h2>

<div class="msg">
<%=msg%>
</div>

<%

try{

    Statement st=conn.createStatement();

    ResultSet rs=
    st.executeQuery(
    "SELECT * FROM tasks ORDER BY id DESC"
    );

    while(rs.next()){
%>

<div class="task">

<form method="post">

<input
type="hidden"
name="id"
value="<%=rs.getInt("id")%>">

<label>Task</label>

<input
type="text"
name="task"
value="<%=rs.getString("task_name")%>">

<label>Sub Task</label>

<input
type="text"
name="subtask"
value="<%=rs.getString("sub_task")==null?"":rs.getString("sub_task")%>">

<button
type="submit"
name="update">
Update Task
</button>

</form>

</div>

<%
    }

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