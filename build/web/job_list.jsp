<%-- 
    Document   : job_list
    Created on : May 11, 2022, 5:36:24 PM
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
        <title>Answer list</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container-fluid">
            <div class="well">
            <h3>Job List</h3>
            <br>
             <table class="table">
  <thead class="thead-dark">
      <tr>
      <th scope="col">#</th>
      <th scope="col">Title</th>
      <th scope="col">Company</th>
      <th scope="col">Education</th>
      <th scope="col">Image</th>
      <th scope="col">Date</th>
      <th scope="col">Time</th>
      <th scope="col">Location</th>
      <th scope="col">Link</th>
      <th scope="col">Remove</th>
      
    </tr>
  </thead>
  <tbody>
      <%
                            Connection cn=null;
                            Statement st=null;
  int i=1;
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
  String sql="select * from job";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
    <tr>
  <form action="job_table" method="post">
      <th scope="row"><%=i++%></th>
      <input type="hidden" value=" <%=rs.getString("id")%>" name="id">
      <td name="jname">
        <%=rs.getString("jobtitle")%>

      </td>
      <td name="cname">
          <%=rs.getString("jname")%>
      </td>
      <td name="edu">
        <%=rs.getString("education")%>
      </td>
      <td name="img">
        
        <img src="<%=rs.getString("Img")%>" height="70" width="100">
      </td>
      <td name="date">
        <%=rs.getString("Date")%>
      </td>
      <td name="ti">
          <%=rs.getString("Time")%>
      </td>
      <td name="loc">
          <%=rs.getString("place")%>
      </td>
      <td name="link">
          <%=rs.getString("link")%>
      </td>
      <td>
          <input type="submit" class="form-control btn-danger" value="Delete" name="btn">
      </td>
      
      </form>
    </tr>
     <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %> 
    
  </tbody>
</table>


        </div>
            </div>
    </body>
</html>
