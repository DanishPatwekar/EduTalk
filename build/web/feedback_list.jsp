<%-- 
    Document   : feedback_list
    Created on : Nov 14, 2021, 4:47:33 PM
    Author     : CodeExpert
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
        <title>Feedback list</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container-fluid">
        <div class="container">
            <h3>Feedback List</h3>
            <br>
             <table class="table">
  <thead class="thead-dark">
      <tr>
      <th scope="col">#</th>
      <th scope="col">Name</th>
      <th scope="col">Contact</th>
      <th scope="col">Email</th>
      <th scope="col">Message</th>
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
  String sql="select * from feedback";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
    <tr>
      <th scope="row"><%=i++%></th>
      <td><%=rs.getString("name")%></td>
      <td><%=rs.getString("contact")%></td>
      <td><%=rs.getString("email")%></td>
      <td><%=rs.getString("message")%></td>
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
