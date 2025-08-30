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
public class like extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       PrintWriter out=resp.getWriter();

       String event=req.getParameter("btn");

       Database db=new Database();
       String result=db.connectdb();
       out.println(result);

       HttpSession session=req.getSession();

       if(db.Duplicate("select * from like_table where q_no='"+session.getAttribute("id")+"' and u_id='"+session.getAttribute("uid") +"'").equals("true"))
       {
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Sorry...! You have already liked');");
        out.println("location='next_view.jsp';");
        out.println("</script>");
       }
       else
       {

       if(event.equals("Like"))
       {
        String insert=db.Insert("insert into like_table(q_no,u_id,like_count)values('"+session.getAttribute("id")+"','"+session.getAttribute("uid")+"','1')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Thank you...! You have liked post');");
        out.println("location='next_view.jsp';");
        out.println("</script>");
       }
       }
    }


}
