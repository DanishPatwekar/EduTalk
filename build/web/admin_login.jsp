<%-- 
    Document   : admin_login
    Created on : Nov 14, 2021, 4:42:15 PM
    Author     : CodeExpert
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Login</title>
       
    </head>
    <body>
        <%@include file="mainpage.jsp" %>
        <form action="admin_login" method="post">
        <div class="row">
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
                 <div class="container-fluid">
        <div class="container">
            <h3>Admin Login</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Username</label>
            <input type="text" class="form-control" name="user" placeholder="Username" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Password</label>
            <input type="password" class="form-control" name="password" placeholder="Password" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-info btn-block col-12" name="btn" value="Login">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
                <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <a href="adminregister.jsp" class="btn btn-danger btn-block col-12">Create a new account</a>
            
            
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
