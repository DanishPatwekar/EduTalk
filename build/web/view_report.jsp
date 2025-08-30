<%-- 
    Document   : view_report
    Created on : May 18, 2022, 6:50:15 PM
    Author     : prana
--%>

<%@page import="net.sf.jasperreports.engine.JasperRunManager"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.io.File"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View_Report</title>
    </head>
    <body>
        <%
            Connection conn = null;
            String event=request.getParameter("abc");
            String salary=request.getParameter("salary");
            
            
            
            
            try {
                Class.forName("com.mysql.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/Discuss_forum", "root", "");
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            
            if(event.equals("Questions"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\Question.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);

            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
            
            if(event.equals("ANSWERS"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\Answer1.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);

            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
            if(event.equals("CAREER"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\career.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);

            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
            if(event.equals("ABOVE 5LAP"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\job1.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
            parameters.put("salary", salary);
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);
  
            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
            
            if(event.equals("VIEW ALL JOB"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\job2.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
//            parameters.put("salary", salary);
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);
  
            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
            
            if(event.equals("BELOW 5LPA"))
            {
            
            File reportFile = new File(application.getRealPath("Discussion_report\\job3.jasper"));//your report_name.jasper file
            Map parameters = new HashMap();
            parameters.put("salary", salary);
            byte[] bytes = JasperRunManager.runReportToPdf(reportFile.getPath(), parameters, conn);
  
            response.setContentType("application/pdf"); 
            response.setContentLength(bytes.length);
            ServletOutputStream outStream = response.getOutputStream();
            outStream.write(bytes, 0, bytes.length);
            outStream.flush();
            outStream.close();
                       }
        %>
    </body>
</html>
