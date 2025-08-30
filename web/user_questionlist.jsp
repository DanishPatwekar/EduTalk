<%-- 
    Document   : user_questionlist
    Created on : Nov 16, 2021, 2:13:01 PM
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
        <%@include file="user_header.jsp" %>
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
      <th scope="col">Question Code</th>
      <th scope="col">Description</th>
       <th scope="col">Edit</th>
       <th scope="col">Delete</th>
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
  String sql="select * from qusetions where uid='"+session.getAttribute("uid") +"'";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
    <tr>
  <form action="user_questionlist" method="post">
      <th scope="row"><%=i++%></th>
      <input type="hidden" name="id" value="<%=rs.getString("id")%>" >
      <input type="hidden" name="uid" value="<%=rs.getString("uid")%>" >
      <td><input type="text" name="title" value="<%=rs.getString("title")%>" placeholder="Title" class="form-control"></td>
      <td><input type="text" name="language" value="<%=rs.getString("language")%>" placeholder="Language" class="form-control"></td>
      <td><input type="text" name="qustion" value="<%=rs.getString("qustion")%>" placeholder="Question" class="form-control"></td>
      <td><input type="text" name="code" value="<%=rs.getString("code")%>" placeholder="Code" class="form-control"></td>
      <td><input type="text" name="description" value="<%=rs.getString("description")%>" placeholder="Description" class="form-control"></td>
      <td><input type="submit" name="btn" value="Edit" class="btn btn-success"></td>
      <td><input type="submit" name="btn" value="Delete" class="btn btn-danger"></td>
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
