<%@ page import="java.sql.*"%>

<%
Connection conn=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

conn=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/habit_tracker",
"root",
"root"
);

}
catch(Exception e){

out.println(e);

}
%>