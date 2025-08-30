<%-- 
    Document   : user_job
    Created on : May 10, 2022, 6:10:27 PM
    Author     : prana
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Job</title>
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
                font-weight: bold;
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
          String sql="select * from job ";
          ResultSet rs=st.executeQuery(sql);
          while(rs.next())
            {
              
          
  
    %>
<div class="abc">
	<div class="row">
		
		<div class="col-sm-12">
                    <img src="<%=rs.getString("Img")%>" height="200" width="250">
                        <p></p>
		</div>

	</div>
	<br>
		<div class="row">
		<div class="col-sm-12">
			<p><%=rs.getString("jobtitle")%></p>
			<p><%=rs.getString("jname")%></p>
			<p><%=rs.getString("education")%></p>
			<p><%=rs.getString("Date")%></p>
			<p><%=rs.getString("Time")%></p>
                       <p><%=rs.getString("sal")%></p>
                        <p><%=rs.getString("place")%></p>
                        
                        <p> <a href="<%=rs.getString("link")%>"> <button class="form-control btn btn-info">Apply</button></a></p>
                        
                        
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
    </body>
</html>
