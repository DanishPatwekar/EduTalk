/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author CodeExpert
 */
public class user_login extends HttpServlet {
    Connection cn=null;
    Statement st=null;
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
       
       String username=req.getParameter("user");
       String password=req.getParameter("password");
       
       String event=req.getParameter("btn");
       
       out.println(username);
       out.println(password);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       HttpSession session=req.getSession();
       
       if(event.equals("Login"))
       {
           try
             {
             Class.forName("com.mysql.jdbc.Driver");
             cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Discuss_forum","root","");
             st=cn.createStatement();
             String sql="select * from user_register where email='"+username.toString()+"' and password='"+password.toString()+"'";
             ResultSet rs=st.executeQuery(sql);
             if(rs.next())
             {
               session.setAttribute("email", rs.getString("email"));
               session.setAttribute("password", rs.getString("password"));
               session.setAttribute("contact", rs.getString("contact"));
               session.setAttribute("address", rs.getString("address"));
               session.setAttribute("name", rs.getString("name"));
               session.setAttribute("uid", rs.getString("id"));
                
                resp.sendRedirect("profile_page.jsp");
             }
             else
             {
                  resp.setContentType("text/html;charset=UTF-8");
                  out.println("<script type=\"text/javascript\">");
                  out.println("alert('Login failed');");
                  out.println("location='user_login.jsp';");
                  out.println("</script>");
             }
             
             
             }catch(Exception ex)
             {
               out.println(ex.toString());
             } 
       }
    }

    
}
