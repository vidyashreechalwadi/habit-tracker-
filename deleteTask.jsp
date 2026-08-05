<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if(request.getParameter("id") != null){

    try{

        int id = Integer.parseInt(request.getParameter("id"));

        PreparedStatement ps =
            conn.prepareStatement("DELETE FROM tasks WHERE id=?");

        ps.setInt(1, id);

        ps.executeUpdate();

        ps.close();

        response.sendRedirect("deleteTask.jsp");
        return;

    }catch(Exception e){

        out.println("Error : " + e);

    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Task</title>

<style>

body{
    font-family: Arial;
    background:#f4f6f9;
    padding:30px;
}

.container{
    width:700px;
    margin:auto;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 0 10px lightgray;
}

.task{
    padding:15px;
    margin:10px 0;
    background:#f8f9fa;
    border-left:5px solid red;
}

.deleteBtn{
    background:red;
    color:white;
    border:none;
    padding:8px 15px;
    cursor:pointer;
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

<h2>Delete Tasks</h2>

<%

try{

    Statement st = conn.createStatement();

    ResultSet rs =
        st.executeQuery("SELECT * FROM tasks ORDER BY id DESC");

    while(rs.next()){

%>

<div class="task">

<b>Task:</b>
<%= rs.getString("task_name") %>

<br><br>

<b>Sub Task:</b>
<%= rs.getString("sub_task") %>

<br><br>

<a href="deleteTask.jsp?id=<%= rs.getInt("id") %>">
<button class="deleteBtn">Delete</button>
</a>

</div>

<%

    }

    rs.close();
    st.close();

}catch(Exception e){

    out.println("Database Error : " + e);

}

%>

<a href="dashboard.jsp" class="back">
Back to Dashboard
</a>

</div>

</body>
</html>