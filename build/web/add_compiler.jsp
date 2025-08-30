<%-- 
    Document   : add_compiler
    Created on : Nov 14, 2021, 4:45:46 PM
    Author     : CodeExpert
--%>

<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"
        %>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Compiler</title>
        <style>
            ::placeholder
            {
                color:red;
            }
        </style>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <form action="add_compiler" method="post">
        <div class="row">
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
       <div class="container-fluid">
        <div class="container">
            <h3>Add Compiler</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Compilers name</label>
            <select class="form-control" name="name">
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
            <label>Compilers link</label>
            <input type="url" class="form-control" name="link" placeholder="Compilers link" required="">
            
            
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
