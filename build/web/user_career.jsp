<%-- 
    Document   : user_career
    Created on : May 10, 2022, 3:43:53 PM
    Author     : prana
--%>

<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User </title>
        <link rel="stylesheet" href="bootstrap.css">
      
        
        <style type="text/css">
	.abc
	{
     
     width: auto;
     height: auto;
	background-color: whitesmoke;
	display:inline-block;
	margin: 10px;
        padding: 15px;
	}
	p
	{
		text-align: center;
	}
</style>
    <body>
        <%@include file="user_header.jsp" %>
<div class="container">
    <%
      Connection cn=null;
      Statement st=null;
      
      try
      {
          Class.forName("com.mysql.jdbc.Driver");
          cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
          st=cn.createStatement();
          String sql="select * from career ";
          ResultSet rs=st.executeQuery(sql);
          while(rs.next())
            {
              
          
  
    %>
<div class="abc">
	<div class="row">
		
		<div class="col-sm-12">
                    <img src="<%=rs.getString("image")%>" height="200" width="250">
                        <p></p>
		</div>

	</div>
	<br>
		<div class="row">
		<div class="col-sm-12">
			<p><%=rs.getString("title")%></p>
			<p><%=rs.getString("name")%></p>
			<p><%=rs.getString("date")%></p>
			<p><%=rs.getString("time")%></p>
			<p><%=rs.getString("webname")%></p>
                        
                        <p><%=rs.getString("class")%></p>
                        <p><a href="<%=rs.getString("link")%>"style="font-weight: bold;">JOIN OUR WEB </a></p>
                        
                        
		</div>
	</div>
		
	
</div>
    <%
          }
                     }
         catch(Exception ex){
             out.println(ex.toString());
         }
    %>
   
    </body>
</html>
