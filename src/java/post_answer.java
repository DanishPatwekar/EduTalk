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
import javax.servlet.http.HttpSession;

/**
 *
 * @author CodeExpert
 */
public class post_answer extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
        
        PrintWriter out=resp.getWriter();
        
        String answercode=req.getParameter("answercode");
        String description=req.getParameter("description");
        String event=req.getParameter("btn");
        
        
        Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       HttpSession session=req.getSession();
       
       if(event.equals("Post Answer"))
       {
        String insert=db.Insert("insert into post_answers(q_id,answer_code,user_name,description)values('"+session.getAttribute("id") +"','"+answercode.toString()+"','"+session.getAttribute("name") +"','"+description.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Thank you...! You have submited comment/answer');");
        out.println("location='next_view.jsp';");
        out.println("</script>");
       }
        
    }

    
}
