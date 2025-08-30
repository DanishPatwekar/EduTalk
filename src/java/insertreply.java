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
public class insertreply extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        PrintWriter out=resp.getWriter();
        
        String reply=req.getParameter("reply");
        HttpSession session=req.getSession();
        Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       
        String insert=db.Insert("insert into reply(aid,qid,reply,name)values('"+session.getAttribute("aid")+"','"+session.getAttribute("id")+"','"+reply.toString()+"','"+session.getAttribute("name") +"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Reply submited');");
        out.println("location='next_view.jsp';");
        out.println("</script>");
       
    }

    
}
