/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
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
 * @author admin
 */
public class add_notes extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
       
       String tname=req.getParameter("tname");
       String sname=req.getParameter("sname");  
       String da=req.getParameter("da");
       String file=req.getParameter("file");
       String descr=req.getParameter("descr");
       
       String event=req.getParameter("btn");
       
       
       
       Database db=new Database();
       String result=db.connectdb();
       out.println(result);
       
       
       if(event.equals("Save"))
       {
        String insert=db.Insert("insert into add_notes(title,sub_name,date,file,descr)values('"+tname.toString()+"','"+sname.toString()+"','"+da.toString()+"','notes/"+file.toString()+"','"+descr.toString()+"')", "Record inserted");
        out.println(insert);
        resp.setContentType("text/html;charset=UTF-8");
        out.println("<script type=\"text/javascript\">");
        out.println("alert('Records Inserted');");
        out.println("location='add_notes.jsp';");
        out.println("</script>");
       }
    
    }

    

}
