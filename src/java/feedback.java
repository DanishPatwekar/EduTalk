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
 * @author CodeExpert
 */
public class feedback extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
         PrintWriter out=resp.getWriter();
       
       String name=req.getParameter("name");
       String contact=req.getParameter("contact");
       String email=req.getParameter("email");
       String message=req.getParameter("message");
       String event=req.getParameter("btn");
       
       out.println(name);
       out.println(contact);
       out.println(email);
       out.println(message);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       if(event.equals("Save"))
       {
        String insert=db.Insert("insert into feedback(name,contact,email,message)values('"+name.toString()+"','"+contact.toString()+"','"+email.toString()+"','"+message.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Feedback Submited');");
        out.println("location='feedback.jsp';");
        out.println("</script>");
       }
    }

 
}
