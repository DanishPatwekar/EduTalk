<%-- 
    Document   : profile_page
    Created on : Nov 14, 2021, 4:48:02 PM
    Author     : CodeExpert
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Profile page</title>
        
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <form action="profile_page" method="post">
            
        <div class="row">
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
                 <div class="container-fluid">
                      
        <div class="container" id="content">
            <h3>Profile page</h3>
            <br>
        <div class="row">
            <input type="hidden" value="<%=session.getAttribute("id")%>" name="id" >
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Name</label>
            <input type="text" class="form-control" value="<%=session.getAttribute("name")%>" name="name" placeholder="Name" onkeypress="javascript:return isString(event)" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Address</label>
            <input type="text" class="form-control" value="<%=session.getAttribute("address")%>" name="address" placeholder="Address" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
              <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Contact no</label>
            <input type="text" class="form-control" maxlength="10" value="<%=session.getAttribute("contact")%>"  name="contact" placeholder="Contact no" required="" onkeypress="javascript: return isNumber(event)" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
               <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Email id</label>
            <input type="email" class="form-control" value="<%=session.getAttribute("email")%>" name="email" placeholder="Email id" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
               <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Password</label>
            <input type="password" class="form-control" name="password" value="<%=session.getAttribute("password")%>" placeholder="Password" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-info" name="btn" value="Submit">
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
