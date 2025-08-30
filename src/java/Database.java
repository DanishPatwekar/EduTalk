
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author CodeExpert
 */
public class Database {
    
    Connection cn=null;
    Statement st=null;
    
    String connectdb()
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Discuss_forum","root","");
            return ("Connected");
        
        }catch(Exception ex)
        {
            return (ex.toString());
        }
    }
    
    String Insert(String sql,String msg)
    {
       try
       {
        st=cn.createStatement();
        st.executeUpdate(sql);
        return (msg);
       }catch(Exception ex)
       {
         return (ex.toString());
       }
    }
    
    String Update(String sql,String msg)
    {
       try
       {
        st=cn.createStatement();
        st.executeUpdate(sql);
        return (msg);
       }catch(Exception ex)
       {
         return (ex.toString());
       }
    }
    
    String Delete(String sql,String msg)
    {
       try
       {
        st=cn.createStatement();
        st.executeUpdate(sql);
        return (msg);
       }catch(Exception ex)
       {
         return (ex.toString());
       }
    }
    
    
    String Search(String sql,String msg)
    {
       try
       {
        st=cn.createStatement();
        st.executeUpdate(sql);
        return (msg);
       }catch(Exception ex)
       {
         return (ex.toString());
       }
    }
    
    
        String Duplicate(String sql)
    {
       
    try
    {
       
         Class.forName("com.mysql.jdbc.Driver");
         cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/Discuss_forum","root","");
        st=cn.createStatement();
        ResultSet rs=st.executeQuery(sql);
        if(rs.next())
       {
           
         return ("true");
          
                
       }
        else
        {
          return ("false");
        }
      
    }catch(Exception ex)
    {
    return(ex.toString());
    }
    }
    
}
