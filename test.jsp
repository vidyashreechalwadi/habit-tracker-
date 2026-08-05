<%@include file="db.jsp"%>

<h1>

<%

if(conn!=null){

out.println("DATABASE CONNECTED");

}
else{

out.println("NOT CONNECTED");

}

%>

</h1>