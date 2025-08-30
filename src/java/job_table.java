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
public class job_table extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
        PrintWriter out=resp.getWriter();
        
        String Id=req.getParameter("id");
        String Title=req.getParameter("jname");
        String name=req.getParameter("cname");
        String quali=req.getParameter("edu");
        String Image=req.getParameter("img");
        String Date=req.getParameter("date");
        String time=req.getParameter("ti");
        String place=req.getParameter("loc");
        String link=req.getParameter("link");
        
         String button=req.getParameter("btn");
        
        Database db=new Database();
        
        out.println(Id);
        out.println(Title);
        out.println(name);
        out.println(quali);
        out.println(Image);
        out.println(Date);
        out.println(time);
        out.println(place);
        out.println(link);
        
        
        out.println(db.connectdb());
        
        if(button.equals("Delete"))
        {
            String del=db.Delete("delete from job where id='"+Id.toString()+"'", "delete");
            out.println(del);
           resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Record Deleted');");
        out.println("location='job_list.jsp';");
        out.println("</script>");
        }
    }
 
    
}