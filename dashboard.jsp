<%
String user=(String)session.getAttribute("user");

if(user==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Habit Tracker Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f4f6f9;
    padding:30px;
}

/* Header */

.header{

    background:#2c3e50;

    color:white;

    padding:35px;

    border-radius:18px;

    margin-bottom:35px;

    text-align:center;

    box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

.header h1{
    font-size:38px;
    margin-bottom:10px;
}

.header h2{
    font-size:24px;
    font-weight:400;
    margin-bottom:10px;
}

.header p{
    font-size:16px;
    opacity:0.9;
}

/* Cards Grid */

.cards{

    display:grid;

    grid-template-columns:repeat(3,1fr);

    gap:25px;

    max-width:1300px;

    margin:auto;
}

/* Card */

.card{

    background:white;

    padding:35px;

    height:190px;

    border-radius:18px;

    box-shadow:0 5px 15px rgba(0,0,0,0.08);

    display:flex;

    flex-direction:column;

    justify-content:center;

    align-items:center;

    transition:0.3s;
}

.card:hover{

    transform:translateY(-5px);

    box-shadow:0 10px 25px rgba(0,0,0,0.15);
}

.card h3{

    font-size:24px;

    color:#2c3e50;

    margin-bottom:25px;

    text-align:center;
}

/* Buttons */

.card button{

    padding:12px 28px;

    font-size:16px;

    font-weight:600;

    border:none;

    background:#3498db;

    color:white;

    border-radius:8px;

    cursor:pointer;

    transition:0.3s;
}

.card button:hover{
    background:#2980b9;
}

a{
    text-decoration:none;
}

/* Logout */

.logout{

    text-align:center;

    margin-top:40px;
}

.logout button{

    padding:14px 40px;

    font-size:17px;

    font-weight:bold;

    border:none;

    background:#e74c3c;

    color:white;

    border-radius:8px;

    cursor:pointer;
}

.logout button:hover{
    background:#c0392b;
}

/* Responsive */

@media(max-width:1000px){

.cards{
    grid-template-columns:repeat(2,1fr);
}

}

@media(max-width:700px){

.cards{
    grid-template-columns:1fr;
}

}

</style>

</head>

<body>

<div class="header">

    <h1>Habit Tracker Dashboard</h1>

    <h2>Welcome, <%=user%></h2>

    <p>Track your habits and improve your productivity every day</p>

</div>


<div class="cards">

    <div class="card">
        <h3>Add Task</h3>
        <a href="addTask.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Edit Task</h3>
        <a href="editTask.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Delete Task</h3>
        <a href="deleteTask.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Repeat Tasks</h3>
        <a href="repeatTask.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Reminder Tasks</h3>
        <a href="remindTask.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Daily Tracking</h3>
        <a href="dailyTracking.jsp">
            <button>Open</button>
        </a>
    </div>

    <div class="card">
        <h3>Weekly Statistics</h3>
        <a href="weekStats.jsp">
            <button>View</button>
        </a>
    </div>

    <div class="card">
        <h3>Monthly Statistics</h3>
        <a href="monthStats.jsp">
            <button>View</button>
        </a>
    </div>

    <div class="card">
        <h3>Streak Intelligence</h3>
        <a href="streak.jsp">
            <button>Check</button>
        </a>
    </div>

</div>


<div class="logout">

    <a href="logout.jsp">
        <button>Logout</button>
    </a>

</div>

</body>
</html>