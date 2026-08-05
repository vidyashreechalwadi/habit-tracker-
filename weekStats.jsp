<%@page import="java.sql.*"%>
<%@include file="db.jsp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<h1>Weekly Statistics</h1>

<%
Statement st=conn.createStatement();

ResultSet rs=
st.executeQuery(
    "SELECT COUNT(*) as total, " +
    "SUM(CASE WHEN status='Completed' THEN 1 ELSE 0 END) as completed " +
    "FROM tasks " +
    "WHERE YEARWEEK(created_date)=YEARWEEK(CURDATE())"
);

if(rs.next()){
    int total=rs.getInt("total");
    int done=rs.getInt("completed");
%>

Total Tasks:
<h2><%=total%></h2>

Completed:
<h2><%=done%></h2>

Completion Rate:
<h2>
<%= (total==0)?0:(done*100/total)%>%
</h2>

<%
}
%>

<a href="dashboard.jsp">Back</a>