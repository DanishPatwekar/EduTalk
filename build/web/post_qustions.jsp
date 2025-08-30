<%-- 
    Document   : post_qustions
    Created on : Nov 14, 2021, 4:48:25 PM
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
        <title>Post questions</title>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <form action="post_question" method="post">
        <div class="row">
            <div class="col-sm-2"></div>
             <div class="col-sm-8">
                 <div class="container-fluid">
        <div class="container">
            <h3>Post Questions</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Title</label>
            <input type="text" class="form-control" name="title" placeholder="Title" onkeypress="javascript:return isString(event)" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
             <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Language</label>
            
            <select class="form-control" name="language">
                <option>Select</option>
             <%
                         Connection cn=null;
                         Statement st=null;                         
  
            try
                             {
            Class.forName("com.mysql.jdbc.Driver");
            cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
            st=cn.createStatement();
            String sql="select language from language ";
            ResultSet rs=st.executeQuery(sql);
            while(rs.next())
                          {
                            %>
                                <option><%=rs.getString("language")%></option>                           
                          <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %> 
                        </select>
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Question</label>
            <input type="text" class="form-control" name="question" placeholder="Question" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
              <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Code</label>
            <textarea type="text" class="form-control" name="code" placeholder="Code" required=""></textarea>
        </div>
        <div class="col-sm-2"></div>
        </div>
               
               
                <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Description</label>
            <textarea  class="form-control" name="description" placeholder="Description" required=""></textarea>
        </div>
        <div class="col-sm-2"></div>
        </div>
               
            <br>
        
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-info" name="btn" value="Save">
             <input type="reset" class="btn btn-danger" name="btn" value="Cancel">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
                <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
           
            
        </div>
        <div class="col-sm-2"></div>
        </div>
        </div>
                     </div>
            <div class="col-sm-2"></div>
            </div>
        </div>
        </form>
    </body>
</html>

