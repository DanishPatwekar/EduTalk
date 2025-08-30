/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author prana
 */
public class job extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        PrintWriter out=resp.getWriter();
        
         String Title=req.getParameter("jname");
        String name=req.getParameter("cname");
        String quali=req.getParameter("edu");
        String Image=req.getParameter("img");
        String Date=req.getParameter("date");
        String time=req.getParameter("ti");
        String place=req.getParameter("loc");
        String salary=req.getParameter("sal");
        String link=req.getParameter("link");
        
        String button=req.getParameter("btn");
        
        Database db=new Database();
        
        out.println(Title);
        out.println(name);
        out.println(quali);
        out.println(Image);
        out.println(Date);
        out.println(time);
        out.println(place);
        out.println(link);
        
        
        out.println(db.connectdb());
        
       
          if(button.equals("Save"))
          {
              
                String insert=db.Insert("insert into job(jobtitle,jname,education,Img,Date,Time,place,link,sal)values('"+Title.toString()+"','"+name.toString()+"','"+quali.toString()+"','Images/"+Image.toString()+"','"+Date.toString()+"','"+time.toString()+"','"+place.toString()+"','"+link.toString()+"','"+salary.toString()+"')", "Record inserted");
              out.println(insert);
              resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('record inserted');");
        out.println("location='adminjob.jsp';");
        out.println("</script>");
          }
        
       
        
    }
}
