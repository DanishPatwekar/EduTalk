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
public class ad_career extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        PrintWriter out=resp.getWriter();
        
        String Title=req.getParameter("tname");
        String name=req.getParameter("name");
        String date=req.getParameter("da");
        String time=req.getParameter("ti");
        String webname=req.getParameter("webn");
        String weblink=req.getParameter("webl");
        String Image=req.getParameter("img");
        String classes=req.getParameter("clas");
        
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
        
       
          if(button.equals("Save"))
          {
              
              String insert=db.Insert("insert into career(title,name,date,time,webname,link,image,class)values('"+Title.toString()+"','"+name.toString()+"','"+date.toString()+"','"+time.toString()+"','"+webname.toString()+"','"+weblink.toString()+"','Images/"+Image.toString()+"','"+classes.toString()+"')", "Record inserted");
              out.println(insert);
              resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('record inserted');");
        out.println("location='admincareer.jsp';");
        out.println("</script>");
          }
        
    }
  
}