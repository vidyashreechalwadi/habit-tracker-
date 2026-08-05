<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
String user = (String)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

Integer userId = (Integer)session.getAttribute("userId");

/* If userId is missing, get it from database */
if(userId == null){

    try{

        PreparedStatement getUser =
        conn.prepareStatement(
        "SELECT id FROM users WHERE username=?"
        );

        getUser.setString(1,user);

        ResultSet userRs =
        getUser.executeQuery();

        if(userRs.next()){

            userId = userRs.getInt("id");

            session.setAttribute(
            "userId",
            userId
            );

        }

        userRs.close();
        getUser.close();

    }catch(Exception e){

        out.println("Error: " + e.getMessage());

    }

}

/* Still null? Go back to login */
if(userId == null){

    response.sendRedirect("login.jsp");
    return;

}

String msg = "";
%>