<%@ page import="java.sql.*"%>
<%@ include file="db.jsp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<h1>Streak Intelligence</h1>

<%
Statement st=conn.createStatement();

// Get consecutive days with completed tasks
ResultSet rs=st.executeQuery(
    "SELECT COUNT(DISTINCT created_date) as streak " +
    "FROM tasks " +
    "WHERE status='Completed' " +
    "AND created_date IS NOT NULL"
);

if(rs.next()){
%>

Current Completion Streak:
<h2><%=rs.getInt("streak")%> Days</h2>

<%
}

// Get total tasks completed
rs = st.executeQuery(
    "SELECT COUNT(*) as total_completed FROM tasks WHERE status='Completed'"
);
if(rs.next()){
%>
Total Tasks Completed:
<h2><%=rs.getInt("total_completed")%></h2>

<%
}

// Get completion rate
rs = st.executeQuery(
    "SELECT " +
    "COUNT(*) as total, " +
    "SUM(CASE WHEN status='Completed' THEN 1 ELSE 0 END) as completed " +
    "FROM tasks"
);
if(rs.next()){
    int total = rs.getInt("total");
    int completed = rs.getInt("completed");
    int rate = (total==0)?0:(completed*100/total);
%>

Overall Completion Rate:
<h2><%=rate%>%</h2>

<%
}
%>

<a href="dashboard.jsp">Back</a>