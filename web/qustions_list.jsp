<%-- 
    Document   : qustions_list
    Created on : Nov 14, 2021, 4:46:44 PM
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
        <title>Question list</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container-fluid">
        <div class="container">
            <h3>Question List</h3>
            <br>
             <table class="table">
  <thead class="thead-dark">
      <tr>
      <th scope="col">#</th>
      <th scope="col">Title</th>
      <th scope="col">Language</th>
      <th scope="col">Question</th>
      <th scope="col">Code</th>
      <th scope="col">Description</th>
      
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
  String sql="select * from qusetions ";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
    <tr>
  <form action="" method="post">
      <th scope="row"><%=i++%></th>
      <td><%=rs.getString("title")%></td>
      <td><%=rs.getString("language")%></td>
      <td><%=rs.getString("qustion")%></td>
      <td><%=rs.getString("code")%></td>
      <td><%=rs.getString("description")%></td>
      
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
