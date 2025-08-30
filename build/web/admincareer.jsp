<%-- 
    Document   : admincareer
    Created on : May 9, 2022, 2:56:21 PM
    Author     : prana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Career</title>
    </head>
    <body>
        <%@include file="Admin_header.jsp" %>
        <form action="ad_career" method="post">
        <div class="row">
            <div class="col-sm-3"></div>
             <div class="col-sm-6">
       <div class="container-fluid">
        <div class="container">
            <h3>Career Guidance</h3>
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
            <label>Name</label>
            <input type="text"  class="form-control" placeholder="Name" name="name">
             
            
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
             <label>Time</label>
             <input type="time"  class="form-control" name="ti">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Webinar Name</label>
             <input type="text"  class="form-control" placeholder="Webinar Name" name="webn">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Webinar Link</label>
             <input type="text"  class="form-control" placeholder="Webinar Link" name="webl">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Image</label>
            <input type="file"  class="form-control" name="img">
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
             <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
             <label>Classes and Course</label>
             <input type="text"  class="form-control" placeholder="Classes and course" name="clas">
            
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
