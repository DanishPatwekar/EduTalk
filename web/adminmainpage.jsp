<%-- 
    Document   : Admin_header
    Created on : Nov 8, 2021, 12:19:02 PM
    Author     : CodeExpert
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>EduTalk</title>
        <link rel="stylesheet" href="bootstrap.min.css">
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
            body
            {
                background-color: whitesmoke;
                
            }
            .container
            {
                background-color: black;
                margin-top: 30px;
                margin-bottom: 50px;       
                border-radius: 10px;
            }
            .well
            {
                display: inline-block;
                width: 100%;
                max-width: 555px;
                height: auto;
                margin-top: 30px;
                margin-bottom: 30px;
            }
            .d1
            {
                background-color: hsl(27deg 95% 90% / 99%) !important;
                padding: 20px;
                
                border-bottom-left-radius: 40px;
                border-top-right-radius: 40px;
                
            }
            .d2
            { 
                background-color: hsl(206,93%,83.5%) !important;
                padding: 20px;
                border-top-left-radius: 40px;
                border-bottom-right-radius: 40px;
            }
            .d1 p
            {
                text-align: center;
                font-weight: bold;
                color:black;
               
            }
            .d2 p
            {
                text-align: center;
                font-weight: bold;
                color:black;
            }
            
            h1
            {
              text-align: center; 
              color: white;
              font-weight: bold;
            }
           
        </style>
    </head>
    <body>
         
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
      <a class="navbar-brand" href="adminmainpage.jsp"><svg xmlns="http://www.w3.org/2000/svg" style="color: orange" width="30" height="30" fill="currentColor" class="bi bi-chat-square-text" viewBox="0 0 16 16">
  <path d="M14 1a1 1 0 0 1 1 1v8a1 1 0 0 1-1 1h-2.5a2 2 0 0 0-1.6.8L8 14.333 6.1 11.8a2 2 0 0 0-1.6-.8H2a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1h12zM2 0a2 2 0 0 0-2 2v8a2 2 0 0 0 2 2h2.5a1 1 0 0 1 .8.4l1.9 2.533a1 1 0 0 0 1.6 0l1.9-2.533a1 1 0 0 1 .8-.4H14a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H2z"/>
  <path d="M3 3.5a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5zM3 6a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9A.5.5 0 0 1 3 6zm0 2.5a.5.5 0 0 1 .5-.5h5a.5.5 0 0 1 0 1h-5a.5.5 0 0 1-.5-.5z"/>
</svg> EduTalk</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarColor01">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
            <a class="nav-link active" href="adminmainpage.jsp">Home
            <span class="visually-hidden">(current)</span>
          </a>
        </li>
        
        <li class="nav-item">
            <a class="nav-link" href="aabout.jsp">About</a>
        </li>
        
      </ul>
      <form class="d-flex">
          <a href="admin_login.jsp" class="btn btn-info my-2 my-sm-0">Login</a>
          <a href="adminregister.jsp" class="btn btn-warning my-2 my-sm-0">Register</a>
          
      </form>
    </div>
  </div>
</nav>
        <div class="container-fluid">
        <div class="container">
            <div class="well d1">
                <br>
                <p><svg xmlns="http://www.w3.org/2000/svg" style="color:orange;" width="40" height="40" fill="currentColor" class="bi bi-search" viewBox="0 0 16 16">
  <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z"/>
</svg></p>
                <p>Find the best answer to your technical question, 
                    <br>help others answer theirs</p>
                <br>
                
                <p>A community-based space to find and contribute answers to technical challenges, and one of the most popular websites in the world.</p>
            </div>
            <div class="well d2">
                <br>
                <p><svg xmlns="http://www.w3.org/2000/svg" style="color: blue" width="40" height="40" fill="currentColor" class="bi bi-lock" viewBox="0 0 16 16">
  <path d="M8 1a2 2 0 0 1 2 2v4H6V3a2 2 0 0 1 2-2zm3 6V3a3 3 0 0 0-6 0v4a2 2 0 0 0-2 2v5a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2V9a2 2 0 0 0-2-2zM5 8h6a1 1 0 0 1 1 1v5a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V9a1 1 0 0 1 1-1z"/>
</svg></p>
                <p>Want a secure, private spacefor your  <br> technical knowledge? </p>
                <br>
                
                <p>A community-based space to find and contribute answers to technical challenges, and one of the most popular websites in the world.</p>
            </div>
            
            <h1>Every developer, data scientist system, admin mobile, developer game, developer has a
tab open to Stack Overflow</h1>
            <br>
        </div>
            
        </div>
        
    </body>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" ></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.min.js"  crossorigin="anonymous"></script>
</html>
