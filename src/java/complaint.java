/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author prana
 */
public class complaint extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
        
        PrintWriter out=resp.getWriter();
        
        
         String name=req.getParameter("name");
       String contact=req.getParameter("contact");
       String email=req.getParameter("email");
       String title=req.getParameter("tit");
       String subject=req.getParameter("sub");
       String description=req.getParameter("des");
       String event=req.getParameter("btn");
       
       out.println(name);
       out.println(contact);
       out.println(email);
       out.println(title);
        out.println(subject);
         out.println(description);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       if(event.equals("Send_Complaint"))       
       {
        String insert=db.Insert("insert into complaint(name,contact,email,title,subject,description)values('"+name.toString()+"','"+contact.toString()+"','"+email.toString()+"','"+title.toString()+"','"+subject.toString()+"','"+description.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Feedback Submited');");
        out.println("location='complaint.jsp';");
        out.println("</script>");
       }
    }

      
}