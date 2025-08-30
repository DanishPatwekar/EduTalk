<%-- 
    Document   : report
    Created on : May 18, 2022, 4:49:59 PM
    Author     : prana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>
            Report 
        </title>
         <%@include file="user_header.jsp" %>
    </head>
    <body>
        <form action="view_report.jsp" method="post">
        <br>
        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    
                </div>
                <div class="col-md-4">
                    <center><h2>REPORT</h2></center>
                </div>
                <div class="col-md-4">
                    
                </div>
            </div><Br><br>
            <div class="row">
                <div class="col-md-4">
                    <input type="submit"  name="abc" class="form-control btn btn-primary" value="Questions"><br><br>
                     <input type="text" name="salary" class="form-control" placeholder="Enter Above 5LAP"><br><Br>
                   <input type="submit" name="abc" class="form-control btn btn-info" value="ABOVE 5LAP"><br><br>
                </div>
                <div class="col-md-4"> 
                     <input type="submit" name="abc" class="form-control btn btn-success" value="ANSWERS"><br><br>
                     <center><label class="form-control"><b>View All JOB</b> </label></center><br><br>
                     <input type="submit" name="abc" class="form-control btn btn-info" value="VIEW ALL JOB">
                </div>
                <div class="col-md-4">
                    <input type="submit" name="abc" class="form-control btn btn-warning" value="CAREER"><br><br>
                     <input type="text" name="salary" class="form-control" placeholder="Enter Below 5LPA"><br><Br>
                     <input type="submit" name="abc" class="form-control btn btn-info" value="BELOW 5LPA"><br><br>
                </div>
        </div>
        </div>
    </body>
</html>
