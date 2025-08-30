<%-- 
    Document   : answe_list
    Created on : Nov 14, 2021, 4:47:13 PM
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
        <title>Answer list</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <div class="container-fluid">
        <div class="container">
            <h3>Answer List</h3>
            <br>
             <table class="table">
  <thead class="thead-dark">
      <tr>
      <th scope="col">#</th>
      <th scope="col">Q no</th>
      <th scope="col">Answer code</th>
      <th scope="col">Description</th>
      <th scope="col">User name</th>
      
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
  String sql="select * from post_answers";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
    <tr>
      <th scope="row"><%=i++%></th>
      <td><%=rs.getString("q_id")%></td>
      <td><%=rs.getString("answer_code")%></td>
      <td><%=rs.getString("description")%></td>
      <td><%=rs.getString("user_name")%></td>
      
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
