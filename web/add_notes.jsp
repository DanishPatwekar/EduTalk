<%-- 
    Document   : add_notes
    Created on : 15 Dec, 2023, 9:49:10 AM
    Author     : admin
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
        <title>Career</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <form action="add_notes" method="post">
        <div class="row">
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
       <div class="container-fluid">
        <div class="container">
            <h3>Add Notes</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Title</label>
            <input type="text" placeholder="Title" class="form-control" name="tname">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Subject Name</label>
            <select class="form-control" name="sname">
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
             <label>Date</label>
            <input type="date"  class="form-control" name="da">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Files</label>
            <input type="file"  class="form-control" name="file">         
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Description</label>
             <textarea class="form-control" name="descr" placeholder="Enter Address"></textarea>      
        </div>
        <div class="col-sm-2"></div>
        </div>
            
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-info" name="btn" value="Save">
             <input type="submit" class="btn btn-danger" name="btn" value="Cancel">
            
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
            <div class="col-sm-3"></div>
            </div>
        </div>
            </form>
    </body>
</html>
