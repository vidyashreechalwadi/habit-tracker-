<%@ page language="java" contentType="application/json; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.time.*, java.time.format.*, org.json.simple.*" %>
<%@ include file="db.jsp"%>

<%
// Set JSON content type
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");

// Get current time
LocalTime now = LocalTime.now();
String currentTime = now.format(DateTimeFormatter.ofPattern("HH:mm"));

// Fetch tasks that are due now or within the next 5 minutes
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery(
    "SELECT id, task_name, sub_task, reminder_time FROM tasks " +
    "WHERE reminder_time IS NOT NULL " +
    "AND status='Pending' " +
    "AND TIME(reminder_time) <= TIME(DATE_ADD(NOW(), INTERVAL 5 MINUTE))"
);

JSONArray remindersArray = new JSONArray();

while(rs.next()) {
    JSONObject reminderObj = new JSONObject();
    reminderObj.put("id", rs.getInt("id"));
    reminderObj.put("taskName", rs.getString("task_name"));
    reminderObj.put("subtask", rs.getString("sub_task") != null ? rs.getString("sub_task") : "");
    reminderObj.put("reminderTime", rs.getString("reminder_time"));
    remindersArray.add(reminderObj);
}

rs.close();
st.close();

// Output JSON
out.print(remindersArray.toJSONString());
%>