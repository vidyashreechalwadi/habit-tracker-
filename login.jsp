<%@ page import="java.sql.*"%>
<%@ include file="db.jsp"%>

<%
request.setCharacterEncoding("UTF-8");

String action=request.getParameter("action");

String username=request.getParameter("username");
String password=request.getParameter("password");
String email=request.getParameter("email");

String message="";
String type="";


/* LOGIN */

if("login".equals(action)){

    try{

        PreparedStatement ps=
        conn.prepareStatement(
        "SELECT * FROM users WHERE username=? AND password=?"
        );

        ps.setString(1,username);
        ps.setString(2,password);

        ResultSet rs=ps.executeQuery();

        if(rs.next()){

            session.setAttribute("user",username);

            response.sendRedirect("dashboard.jsp");

        }
        else{

            message="Invalid Username or Password";
            type="error";

        }

    }
    catch(Exception e){

        message=e.getMessage();
        type="error";

    }

}



/* REGISTER */

if("register".equals(action)){

    try{

        PreparedStatement check=
        conn.prepareStatement(
        "SELECT * FROM users WHERE username=?"
        );

        check.setString(1,username);

        ResultSet crs=check.executeQuery();

        if(crs.next()){

            message="Username Already Exists";
            type="error";

        }
        else{

            PreparedStatement ps=
            conn.prepareStatement(
            "INSERT INTO users(username,password,email,created_date) VALUES(?,?,?,CURDATE())"
            );

            ps.setString(1,username);
            ps.setString(2,password);
            ps.setString(3,email);

            int x=ps.executeUpdate();

            if(x>0){

                message="Registration Successful! Please Login";
                type="success";

            }

        }

    }
    catch(Exception e){

        message=e.getMessage();
        type="error";

    }

}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Habit Tracker</title>

<link rel="preconnect" href="https://fonts.googleapis.com">

<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:'Poppins',sans-serif;

    background-image:url('https://images.pexels.com/photos/1292115/pexels-photo-1292115.jpeg');

    background-size:cover;
    background-position:center;

    min-height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;

    padding:20px;
}

/* MAIN CONTAINER */

.container{

    width:420px;

    background:rgba(255,255,255,0.96);

    backdrop-filter:blur(10px);

    border-radius:24px;

    padding:35px;

    box-shadow:
    0 10px 40px rgba(0,0,0,0.3);

    transition:0.3s;
}

.container:hover{
    transform:translateY(-4px);
}

/* TABS */

.tabs{

    display:flex;

    margin-bottom:30px;

    border-radius:14px;

    overflow:hidden;

    background:#f1f1f1;
}

.tab{

    flex:1;

    padding:16px;

    border:none;

    cursor:pointer;

    font-size:18px;

    font-weight:600;

    font-family:'Poppins',sans-serif;

    background:transparent;

    transition:0.3s;
}

.tab:hover{
    background:#e9e9e9;
}

.tab.active{

    background:#f97316;

    color:white;
}

/* FORMS */

.form{
    display:none;
}

.form.active{
    display:block;
}

/* HEADINGS */

h2{

    text-align:center;

    font-size:36px;

    font-weight:700;

    color:#f97316;

    margin-bottom:28px;
}

/* INPUTS */

.inputBox{
    margin-bottom:18px;
}

.inputBox label{

    display:block;

    margin-bottom:8px;

    font-size:15px;

    font-weight:500;

    color:#444;
}

input{

    width:100%;

    padding:15px 18px;

    border:1px solid #ddd;

    border-radius:12px;

    background:#f9f9f9;

    font-size:16px;

    font-family:'Poppins',sans-serif;

    transition:0.3s;
}

input:focus{

    outline:none;

    border-color:#f97316;

    background:white;

    box-shadow:0 0 0 4px rgba(249,115,22,0.15);
}

input::placeholder{
    color:#999;
}

/* BUTTON */

.submitBtn{

    width:100%;

    padding:15px;

    border:none;

    border-radius:12px;

    background:#3498db;

    color:white;

    font-size:17px;

    font-weight:600;

    font-family:'Poppins',sans-serif;

    cursor:pointer;

    transition:0.3s;
}

.submitBtn:hover{

    background:#2980b9;

    transform:translateY(-2px);
}

/* MESSAGE */

.msg{

    margin-top:20px;

    padding:14px;

    border-radius:10px;

    text-align:center;

    font-size:15px;

    font-weight:500;
}

.error{

    background:#ffe5e5;

    color:#d63031;
}

.success{

    background:#e4ffe7;

    color:#27ae60;
}

/* MOBILE */

@media(max-width:480px){

    .container{
        width:100%;
        padding:25px;
    }

    h2{
        font-size:28px;
    }

    .tab{
        font-size:15px;
    }
}

</style>
</head>

<body>

<div class="container">

    <!-- TABS -->

    <div class="tabs">

        <button
        class="tab active"
        onclick="showForm('login')">

        Login

        </button>

        <button
        class="tab"
        onclick="showForm('register')">

        Register

        </button>

    </div>



    <!-- LOGIN FORM -->

    <div id="loginForm" class="form active">

        <h2>Welcome Back</h2>

        <form method="post">

            <input
            type="hidden"
            name="action"
            value="login">

            <div class="inputBox">

                <label>Username</label>

                <input
                type="text"
                name="username"
                placeholder="Enter your username"
                required>

            </div>

            <div class="inputBox">

                <label>Password</label>

                <input
                type="password"
                name="password"
                placeholder="Enter your password"
                required>

            </div>

            <button
            class="submitBtn"
            type="submit">

            Sign In

            </button>

        </form>

    </div>



    <!-- REGISTER FORM -->

    <div id="registerForm" class="form">

        <h2>Create Account</h2>

        <form method="post">

            <input
            type="hidden"
            name="action"
            value="register">

            <div class="inputBox">

                <label>Username</label>

                <input
                type="text"
                name="username"
                placeholder="Choose username"
                required>

            </div>

            <div class="inputBox">

                <label>Password</label>

                <input
                type="password"
                name="password"
                placeholder="Create password"
                required>

            </div>

            <div class="inputBox">

                <label>Email</label>

                <input
                type="email"
                name="email"
                placeholder="Enter email">

            </div>

            <button
            class="submitBtn"
            type="submit">

            Create Account

            </button>

        </form>

    </div>



    <!-- MESSAGE -->

    <%
    if(!message.equals("")){
    %>

    <div class="msg <%=type%>">

        <%=message%>

    </div>

    <%
    }
    %>

</div>



<script>

function showForm(type){

    document
    .getElementById("loginForm")
    .classList.remove("active");

    document
    .getElementById("registerForm")
    .classList.remove("active");

    document
    .querySelectorAll(".tab")
    .forEach(t=>t.classList.remove("active"));

    if(type==="login"){

        document
        .getElementById("loginForm")
        .classList.add("active");

        document
        .querySelectorAll(".tab")[0]
        .classList.add("active");

    }
    else{

        document
        .getElementById("registerForm")
        .classList.add("active");

        document
        .querySelectorAll(".tab")[1]
        .classList.add("active");

    }

}

</script>

</body>
</html>