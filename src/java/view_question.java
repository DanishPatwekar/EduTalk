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
public class view_question extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
         
        PrintWriter out=resp.getWriter();
        String language=req.getParameter("language");
        String id=req.getParameter("id");
       
       String event=req.getParameter("btn");
       
       HttpSession session=req.getSession();
      
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       if(event.equals("Show Qustion"))
       {
       session.setAttribute("language", language);
       session.setAttribute("id", id);
       resp.sendRedirect("next_view.jsp");
       }
    }

    
}
