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
public class user_questionlist extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       PrintWriter out=resp.getWriter();
       String id=req.getParameter("id");
       String uid=req.getParameter("uid");
       String title=req.getParameter("title");
       String language=req.getParameter("language");
       String question=req.getParameter("qustion");
       String code=req.getParameter("code");
       
       String description=req.getParameter("description");
       String event=req.getParameter("btn");
       
       out.println(title);
       out.println(question);
       out.println(code);
       out.println(language);
       out.println(description);
       out.println(id);
       out.println(uid);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
        if(event.equals("Edit"))
       {
        String update=db.Update("update qusetions set title='"+title.toString()+"',language='"+language.toString()+"',qustion='"+question.toString()+"',code='"+code.toString()+"',description='"+description.toString()+"' where id='"+id.toString()+"' and uid='"+uid.toString()+"'", "Record Updated");
        out.println(update);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Question updated');");
        out.println("location='user_questionlist.jsp';");
        out.println("</script>");
       }
        
        
        if(event.equals("Delete"))
       {
        String update=db.Update("delete from  qusetions  where id='"+id.toString()+"' and uid='"+uid.toString()+"'", "Record Updated");
        out.println(update);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Question Deleted');");
        out.println("location='user_questionlist.jsp';");
        out.println("</script>");
       }
    }

   
}
