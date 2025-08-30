<%-- 
    Document   : adminjob
    Created on : May 10, 2022, 4:46:13 PM
    Author     : prana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Jobs</title>
    </head>
   <body>
        <%@include file="Admin_header.jsp" %>
        <form action="job" method="post">
        <div class="row">
            <div class="col-sm-2"></div>
             <div class="col-sm-8">
                 <div class="container-fluid">
        <div class="container">
            <h3>JOB</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Job Title</label>
            <input type="text" class="form-control" name="jname" placeholder="job name" onkeypress="javascript:return isString(event)"   required="">
           
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Company name </label>
            <input type="text" class="form-control" name="cname" placeholder="company name " onkeypress="javascript:return  isString(event)"  required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
              <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Qualification</label>
            <input type="text" class="form-control" name="edu" placeholder="Qualification"  required="">  
        </div>
        <div class="col-sm-2"></div>
        </div>
               <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Image</label>
            <input type="file" class="form-control" name="img" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
               
            <br>
         <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Date</label>
            <input type="date" class="form-control" name="date" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
             <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Time</label>
            <input type="time" class="form-control" name="ti" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Place</label>
            <input type="text" class="form-control" name="loc" placeholder="Place" required="" >
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Salary</label>
            <input type="text" class="form-control" name="sal" placeholder="salary" required="" >
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
            <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Job Link</label>
            <input type="text" class="form-control" name="link" placeholder="Link" required="" >
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-info" name="btn" value="Save">
            <button type="reset" class="btn btn-danger" value="Cancel">CANCEL</button>
             
            
             
            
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
