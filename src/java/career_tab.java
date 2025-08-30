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
public class career_tab extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    
        PrintWriter out=resp.getWriter();
        String Id=req.getParameter("id");
        String Title=req.getParameter("title");
        String name=req.getParameter("name");
        String date=req.getParameter("dat");
        String time=req.getParameter("ti");
        String webname=req.getParameter("web");
        String weblink=req.getParameter("lin");
        String Image=req.getParameter("cl");
        String classes=req.getParameter("img");
        
        String button=req.getParameter("btn");
        
        Database db=new Database();
        
        out.println(Title);
        out.println(name);
        out.println(date);
        out.println(time);
        out.println(webname);
        out.println(weblink);
        out.println(Image);
        out.println(classes);
        out.println(db.connectdb());
        
         if(button.equals("Delete"))
        {
            String del=db.Delete("delete from career where id='"+Id.toString()+"'", "delete");
            out.println(del);
           resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Record Deleted');");
        out.println("location='job_list.jsp';");
        out.println("</script>");
        }
    }

    
}