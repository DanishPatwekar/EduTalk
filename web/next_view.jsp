<%-- 
    Document   : next_view
    Created on : Nov 23, 2021, 10:21:04 AM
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
        <title>JSP Page</title>
         <style>
            .container
            {
           /*  border-bottom-left-radius: 30px;
                border-top-right-radius: 30px;  */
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
            <%
               Connection cn=null;
               Statement st=null;
               Statement st1=null;
               String aid="";
               
               out.println(aid.toString());
               int count = 0;
               try {
                Class.forName("com.mysql.jdbc.Driver");
                 cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
                 st = cn.createStatement();
                ResultSet res = st.executeQuery("SELECT COUNT(*) FROM like_table where q_no='"+session.getAttribute("id") +"'");
                while (res.next()){
                    count = res.getInt(1);
                }
               //out.println("Number of row:"+count);
               }
               catch (Exception ex){
                System.out.println("SQL statement is not executed!");
               }
            %>
           <div class="container-fluid">
               
        <div class="container">
             <%
                             

            
              
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
  String sql="select * from qusetions where language='"+session.getAttribute("language") +"' and id='"+session.getAttribute("id") +"'";
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
                {
                            %>
             <div class="question">
                 
                <div class="row">
                    <div class="col-sm-1"></div>
                    <div class="col-sm-10">
                         <h1><p><%=rs.getString("title")%> </p></h1>
                         <p><%=rs.getString("qustion")%> ?</p>
                         <p><b>Language : <%=rs.getString("language")%></b></p>
                         <h4>Source Code :</h4>
                         <textarea   class="form-control" disabled=""><%=rs.getString("code")%></textarea>
                         <p><b><%=rs.getString("description")%></b></p>
                         <form action="like" method="post">
                         <input type="submit" class="btn btn-outline-info" value="Like" name="btn">
                         <button type="button" class="btn btn-outline-warning"  name="like"><%=count%></button>
                         </form>
                    </div>
                    <div class="col-sm-1"></div>
                </div>
                        
            </div>
      
            <br>
             
            <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %>
                        <hr>
                        
                        <br>
                          <div class="question">
                               <div class="row">
                                   <div class="col-sm-1"></div>
                                   <div class="col-sm-10"> <h4>Answers/Comments</h4></div>
                                   <div class="col-sm-1"></div>
                               </div>
                              
                                   
                         <%
              
            int i=1;
              
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
   st1=cn.createStatement();
  String sql="select * from post_answers where q_id='"+session.getAttribute("id") +"'";
   ResultSet rs=st.executeQuery(sql);
 
  while(rs.next())
                {
      
      aid=rs.getString("id");
                            %>
                          
                            <form action="reply" method="post">
                    
                       <div class="row">
                                  
                                   <div class="col-sm-1"></div>
                       <div class="col-sm-10">
                        <input type="hidden" name="aid" value="<%=rs.getString("id")%>">
                      
                       <h4><p><%=i++%>. <%=rs.getString("user_name")%></p></h4>
                       
                       <textarea class="form-control" disabled="" style="color:green"><%=rs.getString("answer_code")%></textarea>
                       <br>
                       <p><%=rs.getString("description")%></p>
                       
                       <%
                        String sql1="select * from reply where aid='"+aid.toString()+"' and  qid='"+session.getAttribute("id") +"'";
                        ResultSet rs1=st1.executeQuery(sql1);
                        while(rs1.next())
                                {
                       %>
                       <p style="margin-left: 50px;color:black"><span style="color:red">@. </span><%=rs1.getString("name")%></p>
                       <p style="margin-left: 50px;color:black"><%=rs1.getString("reply")%></p>
                       <br>
                       <%
                                 }
                       %>
                       
                       <input type="submit" value="Reply" name="btn" class="btn btn-info">
                       
                       
                    </div>
                      <div class="col-sm-1"></div>
                           </div>
                            </form>
                    
             <br>
                       
         
                           <%
                           }
                           }catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %>
                      
                           </div>
                        <hr>
                        
                        <br>
                        
                        <div class="question">
                 <form action="post_answer" method="post">
                <div class="row">
                    
                    <div class="col-sm-1"></div>
                    <div class="col-sm-10">
                       <h4>Post Answer</h4>
                       <label>Answer code</label>
                       <textarea class="form-control" name="answercode" required=""></textarea>
                        <br>
                         <label>Answer Description</label>
                         <textarea  class="form-control" name="description" required=""></textarea>
                        <br>
                        <input type="submit" value="Post Answer" name="btn" class="btn btn-info">
                    </div>
                    <div class="col-sm-1"></div>
                    
                </div>
                       </form> 
            </div>
                        <hr>
                        <br>
                        
                        <%
                   
  try
                   {
  Class.forName("com.mysql.jdbc.Driver");
  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/discuss_forum","root","");
  st=cn.createStatement();
  String sql="select * from complier_table where complier_name='"+session.getAttribute("language")+"'";
  ResultSet rs=st.executeQuery(sql);
  if(rs.next())
                {
      
      
                            %>
             <div class="question">
                 
                 <div class="row">
                    <div class="col-sm-1"></div>
                    <div class="col-sm-10">
                       
                        
                        <iframe src="<%=rs.getString("link")%>" style="border:2px;" class="form-control" height="500"></iframe>
                         
                    </div>
                    <div class="col-sm-1"></div>
                </div>
                        
            </div>
            <hr>
            <br>
            <%
                           }
                           }
                           catch(Exception ex)
                           
                           {
                               out.println(ex.toString());
                           }

                        %>
        </div>
           </div>
        
    </body>
</html>
