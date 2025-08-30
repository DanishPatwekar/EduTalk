<%-- 
    Document   : complaint
    Created on : May 17, 2022, 6:22:45 AM
    Author     : prana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Complaint</title>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <form action="complaint" method="post">
        <div class="row">
            <div class="col-sm-2"></div>
             <div class="col-sm-8">
                 <div class="container-fluid">
        <div class="container">
            <h3>Complaint</h3>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Name</label>
            <input type="text" class="form-control" name="name" placeholder="Name" onkeypress="javascript:return isString(event)" required="" value="<%=session.getAttribute("name")%>" >
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Contact no</label>
            <input type="text" class="form-control" name="contact" placeholder="Contact no" onkeypress="javascript:return isNumber(event)" required="" value="<%=session.getAttribute("contact")%>">
        </div>
        <div class="col-sm-2"></div>
        </div>
              <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Email id</label>
            <input type="email" class="form-control" name="email" placeholder="Email id" required="" value="<%=session.getAttribute("email")%>">
        </div>
        <div class="col-sm-2"></div>
        </div>
               <br>
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Complaint Title</label>
            <input type="text" class="form-control" name="tit" placeholder="Complaint_title" required="">
        </div>
        <div class="col-sm-2"></div>
        </div>
               
            <br>
             <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Subject</label>
            <input type="text" class="form-control" name="sub" placeholder="Complaint_Subject" onkeypress="javascript:return isString(event)" required="" >
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
             <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            <label>Description</label>
            <textarea  class="form-control" name="des" placeholder="Description" required=""></textarea>
            
        </div>
        <div class="col-sm-2"></div>
        </div>
            <br>
        
        <div class="row">
        <div class="col-sm-2"></div>
        <div class="col-sm-8">
            
            <input type="submit" class="btn btn-warning" name="btn" value="Send_Complaint">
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
