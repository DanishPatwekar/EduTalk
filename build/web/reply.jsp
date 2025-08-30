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
        <form action="insertreply" method="post">
            
        <div class="row">
            <div class="col-sm-2"></div>
             <div class="col-sm-8">
                 <div class="container-fluid">
        <div class="container">
            <h3>Reply Page</h3>
            <br>
        <div class="row">
            
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Reply Message
            </label>
            <textarea type="text" class="form-control"  name="reply" placeholder="Reply here"  required=""></textarea>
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
       
        </div>
                     </div>
            <div class="col-sm-2"></div>
            </div>
        </div>
            
        </form>
    </body>
</html>
