<%-- 
    Document   : adminregister
    Created on : Nov 14, 2021, 4:42:45 PM
    Author     : CodeExpert
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Register</title>
        
        
    </head>
    <body>
        <%@include file="mainpage.jsp" %>
        <form action="admin_register" method="post">
        <div class="row">  
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
                 <div class="container-fluid">
        <div class="container">
            <h3>Admin Register</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Name</label>
            <input type="text" class="form-control" name="name" placeholder="Name" onkeypress="javascript:return isString(event)" required=""> 
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Address</label>
            <input type="text" class="form-control" name="address" placeholder="Address" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Contact no</label>
            <input type="text" class="form-control" name="contact" placeholder="Contact no" onkeypress="javascript:return isNumber(event)" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Email id</label>
            <input type="email" class="form-control" name="email" placeholder="Email id" required="">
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
            
            <input type="submit" class="btn btn-info btn-block col-12" name="btn" value="Signin">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
                <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-danger btn-block col-12" name="btn" value="Cancel">
            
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
