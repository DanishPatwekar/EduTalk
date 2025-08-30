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
public class profile_page extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
       
       String name=req.getParameter("name");
       String address=req.getParameter("address");
         String contact=req.getParameter("contact");
       String email=req.getParameter("email");
         String password=req.getParameter("password");
          String id=req.getParameter("id");
      
       
       String event=req.getParameter("btn");
       
       out.println(name);
       out.println(address);
       out.println(contact);
       out.println(email);
       out.println(password);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
        if(event.equals("Submit"))
       {
        String update=db.Update("update user_register set name='"+name.toString()+"',address='"+address.toString()+"',contact='"+contact.toString()+"',email='"+email.toString()+"',password='"+password.toString()+"' where id='"+id.toString()+"'", "Record Updated");
        out.println(update);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Profile updated');");
        out.println("location='profile_page.jsp';");
        out.println("</script>");
       }
       
       
    }

    
}
