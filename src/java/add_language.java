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
public class add_language extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
         PrintWriter out=resp.getWriter();
       
       String name=req.getParameter("name");
       String description=req.getParameter("description");
         
       String event=req.getParameter("btn");
       
       out.println(name);
       out.println(description);
       
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
        if(event.equals("Save"))    
       {
        String insert=db.Insert("insert into language(language,description)values('"+name.toString()+"','"+description.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Records Inserted');");
        out.println("location='add_compiler.jsp';");
        out.println("</script>");
       }
    }

  
}
