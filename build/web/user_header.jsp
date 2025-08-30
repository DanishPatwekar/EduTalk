
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>EduTalk</title>
        <link rel="stylesheet" href="bootstrap.min.css">
        <style>
            
/*    #video-background {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;
      z-index: -1;
    }

    #content {
      position: relative;
      z-index: 1;
      
      color: #fff;
       background-color:transparent;
       border:solid white 2px;
    }*/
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
                background-color: hsl(206,93%,83.5%) !important;
            }
             h3
           {
               text-align: center;
           }
            .container
           {
               background-color: white;
               margin-top: 30px;
               padding: 30px;
               margin-bottom: 20px;
               border-bottom-left-radius: 30px;
               border-top-right-radius: 30px;
           }
           .thead-dark
           {
           background-color: black;color:white
           }
           
        </style>
    </head>
    <body>
<!--        <video id="video-background" autoplay muted loop>
                          <source src="Images/2.mp4" type="video/mp4">
    Your browser does not support the video tag.
  </video>-->
         <script src="validation.js"></script>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
    <a class="navbar-brand" href="#"><svg xmlns="http://www.w3.org/2000/svg" style="color: orange" width="30" height="30" fill="currentColor" class="bi bi-chat-square-text" viewBox="0 0 16 16">
  <path d="M14 1a1 1 0 0 1 1 1v8a1 1 0 0 1-1 1h-2.5a2 2 0 0 0-1.6.8L8 14.333 6.1 11.8a2 2 0 0 0-1.6-.8H2a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1h12zM2 0a2 2 0 0 0-2 2v8a2 2 0 0 0 2 2h2.5a1 1 0 0 1 .8.4l1.9 2.533a1 1 0 0 0 1.6 0l1.9-2.533a1 1 0 0 1 .8-.4H14a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H2z"/>
  <path d="M3 3.5a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9a.5.5 0 0 1-.5-.5zM3 6a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 0 1h-9A.5.5 0 0 1 3 6zm0 2.5a.5.5 0 0 1 .5-.5h5a.5.5 0 0 1 0 1h-5a.5.5 0 0 1-.5-.5z"/>
</svg> EduTalk</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    
    <div class="collapse navbar-collapse" id="navbarColor01">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
          <a class="nav-link active" href="#">Home
            <span class="visually-hidden">(current)</span>
          </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="profile_page.jsp">Profile page</a>
            
        </li>
        <li class="nav-item">
            <a class="nav-link" href="post_qustions.jsp">Add Questions </a>
        </li>
         <li class="nav-item">
             <a class="nav-link" href="qustions_view.jsp">Questions</a>
        </li>
         <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">List</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="user_questionlist.jsp">Question list</a>
              <div class="dropdown-divider"></div>
          <a class="dropdown-item" href="user_career.jsp"> Career Guidance</a>
           
            <a class="dropdown-item" href="user_job.jsp"> Apply jobs here</a>
            <a class="dropdown-item" href="view_notes.jsp"> Notes</a>
           
           
          </div>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="feedback.jsp">Feedback</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="complaint.jsp">Complaint</a>
        </li>
       
      </ul>
        <form class="d-flex" action="logout" method="post">
        
          <button name="logout" class="btn btn-danger my-2 my-sm-0" type="submit">Logout</button>
      </form>
    </div>
  </div>
</nav>
        
    </body>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js" ></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.min.js"  crossorigin="anonymous"></script>
</html>
