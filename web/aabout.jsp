<%-- 
    Document   : about
    Created on : Nov 24, 2021, 4:05:30 PM
    Author     : CodeExpert
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>About us</title>
        <style>
            /* Default styles for larger screens */

/* Media query for tablets */
@media (max-width: 768px) {
  /* Styles for tablets and smaller screens */
}

/* Media query for smartphones */
@media (max-width: 480px) {
  /* Styles for smartphones and smaller screens */
}
            img{
                width: 100%;
                max-width: 1265px;
                height: auto;
}
        </style>
    </head>
    <body>
        <%@include file="mainpage.jsp" %>
        <div class="container-fluid">
            <div class="container">
                <img src="about.jpg" width="" >
                <br> <br>
                <h4> Who we are</h4>
                <br>
                <h1>Empowering the world to develop technology through collective knowledge.</h1>
                <br>
                <p>Our public platform serves 100 million people every month, making it one of the 50 most popular websites in the world.

                    Our asynchronous knowledge management and collaboration offering Stack Overflow for Teams, is transforming how people work.</p>
            </div>
        </div>
    </body>
</html>
