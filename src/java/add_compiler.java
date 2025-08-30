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
public class add_compiler extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
       
       String name=req.getParameter("name");
       String link=req.getParameter("link");  
       String event=req.getParameter("btn");
       
       out.println(name);
       out.println(link);
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       
       if(event.equals("Save"))
       {
        String insert=db.Insert("insert into complier_table(complier_name,link)values('"+name.toString()+"','"+link.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Records Inserted');");
        out.println("location='add_languages.jsp';");
        out.println("</script>");
       }
    }
  
}
