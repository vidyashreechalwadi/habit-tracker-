<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.time.*, java.time.format.*" %>
<%@ include file="db.jsp"%>

<%
// Get current time
LocalTime now = LocalTime.now();
String currentTime = now.format(DateTimeFormatter.ofPattern("HH:mm"));

// Get current date
String currentDate = LocalDate.now().toString();

// Fetch tasks that have reminders and are not completed
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery(
    "SELECT * FROM tasks WHERE reminder_time IS NOT NULL AND status='Pending' ORDER BY reminder_time"
);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reminder Alerts - Habit Tracker</title>
<style>
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        padding: 20px;
        margin: 0;
    }
    .reminder-container {
        max-width: 800px;
        margin: auto;
    }
    h1 {
        color: white;
        text-align: center;
        margin-bottom: 30px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
    }
    .reminder-card {
        background: white;
        border-radius: 15px;
        padding: 20px;
        margin-bottom: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        animation: slideIn 0.4s ease-out;
        border-left: 5px solid #ff9800;
        transition: all 0.3s ease;
    }
    .reminder-card:hover {
        transform: translateX(5px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.3);
    }
    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateX(-20px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }
    .reminder-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 10px;
    }
    .reminder-time {
        background: #ff9800;
        color: white;
        padding: 5px 12px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: bold;
    }
    .reminder-badge {
        background: #e74c3c;
        color: white;
        padding: 5px 10px;
        border-radius: 20px;
        font-size: 12px;
        animation: pulse 1s infinite;
    }
    @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.05); }
        100% { transform: scale(1); }
    }
    .reminder-title {
        font-size: 20px;
        font-weight: bold;
        color: #333;
        margin: 10px 0;
    }
    .reminder-subtask {
        color: #666;
        margin: 5px 0;
        font-size: 14px;
    }
    .reminder-repeat {
        display: inline-block;
        background: #e8e8e8;
        padding: 3px 10px;
        border-radius: 15px;
        font-size: 12px;
        margin-top: 8px;
    }
    .reminder-actions {
        margin-top: 18px;
        display: flex;
        gap: 10px;
    }
    .complete-btn {
        background: linear-gradient(135deg, #4CAF50, #45a049);
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        cursor: pointer;
        text-decoration: none;
        display: inline-block;
        font-size: 14px;
        font-weight: bold;
        transition: all 0.3s;
    }
    .complete-btn:hover {
        transform: scale(1.05);
        box-shadow: 0 2px 8px rgba(76, 175, 80, 0.4);
    }
    .no-reminders {
        background: white;
        padding: 50px;
        text-align: center;
        border-radius: 15px;
        color: #666;
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }
    .no-reminders h3 {
        color: #4CAF50;
        font-size: 24px;
        margin-bottom: 15px;
    }
    .back-btn {
        display: inline-block;
        margin-top: 20px;
        background: #6c757d;
        color: white;
        padding: 12px 30px;
        text-decoration: none;
        border-radius: 8px;
        text-align: center;
        font-weight: bold;
        transition: all 0.3s;
    }
    .back-btn:hover {
        background: #5a6268;
        transform: translateY(-2px);
    }
    .stats {
        background: rgba(255,255,255,0.2);
        padding: 10px;
        border-radius: 10px;
        text-align: center;
        margin-bottom: 20px;
        color: white;
    }
    .toast-notification {
        position: fixed;
        top: 20px;
        right: 20px;
        background: #333;
        color: white;
        padding: 12px 20px;
        border-radius: 8px;
        z-index: 1000;
        animation: slideInRight 0.3s ease-out;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
    }
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
    .permission-btn {
        background: #4CAF50;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        cursor: pointer;
        margin-bottom: 20px;
        font-weight: bold;
    }
</style>
</head>
<body>
    <div class="reminder-container">
        <h1>⏰ Task Reminders</h1>
        
        <div class="stats">
            <strong>Current Time:</strong> <%= currentTime %> | 
            <strong>Date:</strong> <%= currentDate %>
        </div>
        
        <div style="text-align: center; margin-bottom: 20px;">
            <button id="enableNotifications" class="permission-btn">🔔 Enable Browser Notifications</button>
        </div>

        <%
        boolean hasReminders = false;
        int reminderCount = 0;
        
        while(rs.next()) {
            hasReminders = true;
            reminderCount++;
            String reminderTime = rs.getString("reminder_time");
            if(reminderTime == null) reminderTime = "Not set";
            String repeatType = rs.getString("repeat_type");
            if(repeatType == null) repeatType = "Once";
        %>
        
        <div class="reminder-card" data-task-id="<%= rs.getInt("id") %>" data-task-name="<%= rs.getString("task_name") %>" data-subtask="<%= rs.getString("sub_task") %>">
            <div class="reminder-header">
                <span class="reminder-time">⏰ <%= reminderTime %></span>
                <span class="reminder-badge">🔔 PENDING</span>
            </div>
            <div class="reminder-title">
                📝 <%= rs.getString("task_name") %>
            </div>
            <div class="reminder-subtask">
                📌 <%= rs.getString("sub_task") != null ? rs.getString("sub_task") : "No subtask" %>
            </div>
            <div class="reminder-repeat">
                🔄 Repeat: <%= repeatType %>
            </div>
            <div class="reminder-actions">
                <form action="dailyTracking.jsp" method="post" style="display: inline;">
                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                    <input type="hidden" name="done" value="completed">
                    <button type="submit" class="complete-btn">✅ Mark Complete</button>
                </form>
            </div>
        </div>
        
        <%
        }
        
        if(!hasReminders) {
        %>
        <div class="no-reminders">
            <h3>🎉 No Pending Reminders!</h3>
            <p>You have no pending tasks with reminders. Great job staying on track!</p>
            <br>
            <a href="addTask.jsp" style="background: #4CAF50; color: white; padding: 12px 25px; text-decoration: none; border-radius: 8px; display: inline-block; margin-top: 15px;">
                ➕ Add a new task with reminder
            </a>
        </div>
        <%
        }
        %>
        
        <div style="text-align: center;">
            <a href="dashboard.jsp" class="back-btn">← Back to Dashboard</a>
        </div>
    </div>

    <script>
        let notificationPermission = false;
        
        // Check and show reminder alerts
        function checkReminderAlerts() {
            fetch('checkReminderAPI.jsp')
                .then(response => response.json())
                .then(reminders => {
                    if (reminders && reminders.length > 0) {
                        reminders.forEach(reminder => {
                            // Show browser notification if enabled
                            if (notificationPermission || Notification.permission === "granted") {
                                showBrowserNotification(reminder.taskName, reminder.subtask);
                            }
                            // Show toast notification on page
                            showToastNotification(reminder.taskName, reminder.subtask);
                        });
                    }
                })
                .catch(error => console.error('Error checking reminders:', error));
        }
        
        // Show browser notification
        function showBrowserNotification(taskName, subtask) {
            if (Notification.permission === "granted") {
                const notification = new Notification("🔔 Task Reminder!", {
                    body: `${taskName} - ${subtask || 'No subtask'}`,
                    icon: "https://cdn-icons-png.flaticon.com/512/190/190411.png",
                    badge: "https://cdn-icons-png.flaticon.com/512/190/190411.png",
                    tag: "reminder",
                    renotify: true,
                    silent: false,
                    vibrate: [200, 100, 200]
                });
                
                // Handle notification click
                notification.onclick = function() {
                    window.focus();
                    this.close();
                };
                
                // Auto close after 10 seconds
                setTimeout(() => {
                    notification.close();
                }, 10000);
            }
        }
        
        // Show toast notification on page
        function showToastNotification(taskName, subtask) {
            const toast = document.createElement('div');
            toast.className = 'toast-notification';
            toast.innerHTML = `
                <strong>🔔 Task Reminder!</strong><br>
                📝 ${taskName}<br>
                📌 ${subtask || 'No subtask'}
            `;
            document.body.appendChild(toast);
            
            // Remove toast after 5 seconds
            setTimeout(() => {
                toast.remove();
            }, 5000);
        }
        
        // Request notification permission
        function requestNotificationPermission() {
            if (Notification.permission === "granted") {
                notificationPermission = true;
                showToastNotification("Notifications Enabled", "You will now receive browser notifications");
            } else if (Notification.permission !== "denied") {
                Notification.requestPermission().then(permission => {
                    if (permission === "granted") {
                        notificationPermission = true;
                        showToastNotification("Notifications Enabled", "You will now receive browser notifications");
                    } else {
                        showToastNotification("Notifications Blocked", "Please enable notifications in browser settings");
                    }
                });
            } else {
                showToastNotification("Notifications Blocked", "Please enable notifications in browser settings");
            }
        }
        
        // Check for due reminders (time-based)
        function checkDueReminders() {
            const now = new Date();
            const currentTime = now.getHours().toString().padStart(2, '0') + ':' + 
                               now.getMinutes().toString().padStart(2, '0');
            
            document.querySelectorAll('.reminder-card').forEach(card => {
                const timeElement = card.querySelector('.reminder-time');
                if (timeElement) {
                    let reminderTime = timeElement.textContent.replace('⏰ ', '');
                    if (reminderTime === currentTime) {
                        card.style.animation = 'pulse 0.5s ease-in-out 3';
                        card.style.borderLeftColor = '#e74c3c';
                        
                        const taskId = card.getAttribute('data-task-id');
                        const taskName = card.getAttribute('data-task-name');
                        const subtask = card.getAttribute('data-subtask');
                        
                        // Show notification for due reminder
                        if (notificationPermission || Notification.permission === "granted") {
                            showBrowserNotification(taskName, subtask);
                        }
                        showToastNotification(taskName, subtask);
                    }
                }
            });
        }
        
        // Setup event listeners
        document.getElementById('enableNotifications').addEventListener('click', requestNotificationPermission);
        
        // Auto-check notifications on page load
        window.onload = function() {
            // Check notification permission status
            if (Notification.permission === "granted") {
                notificationPermission = true;
                document.getElementById('enableNotifications').style.display = 'none';
            }
            
            // Initial check
            checkReminderAlerts();
            checkDueReminders();
            
            // Check for reminders every 30 seconds
            setInterval(checkReminderAlerts, 30000);
            
            // Check for due reminders every minute
            setInterval(checkDueReminders, 60000);
            
            // Reload page every 5 minutes to refresh data
            setInterval(function() {
                location.reload();
            }, 300000);
        };
        
        // Show welcome notification if enabled
        if (Notification.permission === "granted") {
            setTimeout(() => {
                showBrowserNotification("Welcome Back!", "You have " + <%= reminderCount %> + " pending reminders");
            }, 1000);
        }
    </script>
</body>
</html>