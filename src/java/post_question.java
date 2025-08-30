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
public class post_question extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
       
       String title=req.getParameter("title");
       String language=req.getParameter("language");
       String question=req.getParameter("question");
       String code=req.getParameter("code");
       
       String description=req.getParameter("description");
       String event=req.getParameter("btn");
       
       out.println(title);
       out.println(question);
       out.println(code);
       
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       HttpSession session=req.getSession();
       
       if(event.equals("Save"))
       {
        String insert=db.Insert("insert into qusetions(title,language,qustion,code,description,uid)values('"+title.toString()+"','"+language.toString()+"','"+question.toString()+"','"+code.toString()+"','"+description.toString()+"','"+session.getAttribute("uid") +"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Question posted');");
        out.println("location='post_qustions.jsp';");
        out.println("</script>");
       }
    }

    
}
