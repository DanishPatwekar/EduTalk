<%-- 
    Document   : qustions_view
    Created on : Nov 17, 2021, 8:25:11 PM
    Author     : CodeExpert
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Question View</title>
        <style>
            .container
            {
                border-bottom-left-radius: 30px;
                border-top-right-radius: 30px;  
            }
   /*       .question
            {
                display: inline-block;
                width: 100%;
                max-width: 535px;
                height: auto;
            }*/
        </style>
    </head>
    <body>
        <%@include file="user_header.jsp" %>
        <div class="container-fluid">
        <div class="container">
            <div class="question">
                <div class="row">
                    <div class="col-sm-1"></div>
                    <div class="col-sm-10">
                        <ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
                            <li class="nav-item">
                              <form action="qustions_view.jsp" method="post">
                                <button type="submit" class="btn btn-outline-secondary" name="lang" value="All">All</button>       
                             </form>
                            <%
                            Connection cn=null;
                            Statement st=null;
  
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
  String sql="select * from language LIMIT 8";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
                            
                        </li>
                        <li class="nav-item">
                            <form action="qustions_view.jsp" method="post">
                                <button type="submit" class="btn btn-outline-warning" name="lang" value="<%=rs.getString("language")%>"><%=rs.getString("language")%></button>
                                
                             </form>
                        </li>
                        
                       
                       
                         <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %>           
             
                       
                        
                        
                      </ul>
                      
                    </div>
                    <div class="col-sm-1"></div>
                </div>
            </div>
         
            <br>
              <%
                           

  String event=request.getParameter("lang");
  
  String sql="";
  if(event==null)
  {   
       
       sql="select * from qusetions"; 
  }
  else
  {    if(event.equals("All"))
       {
         sql="select * from qusetions";
       }
       else
       {
       sql="select * from qusetions where language='"+event.toString()+"'";  
       }       
  }
              
              
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
  
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
             <div class="question">
                 <form action="view_question" method="post">
                <div class="row">
                    <div class="col-sm-1"></div>
                    <div class="col-sm-10">
                        <input type="hidden" value="<%=rs.getString("id")%>" name="id">
                        <p><%=rs.getString("title")%></p>
                        <p><%=rs.getString("qustion")%></p>
                        <p><%=rs.getString("language")%></p>
                         <input type="hidden" value="<%=rs.getString("language")%>" name="language">
                        <input type="submit" value="Show Qustion" class="btn btn-info" name="btn" >
                        
                    </div>
                        <div class="col-sm-1"></div>
                </div>
                        </form>     
            </div>
            <hr>
            <br>
            <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %> 
        </div>
        </div>
    </body>
</html>
