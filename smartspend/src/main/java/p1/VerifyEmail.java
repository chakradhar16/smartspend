package p1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;



@WebServlet("/verifyemail")
public class VerifyEmail extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("email");
		
		HttpSession session=request.getSession();
		session.setAttribute("email", email);
		
		try {
			Class.forName("oracle.jdbc.OracleDriver");
			Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
	    
			PreparedStatement pst = con.prepareStatement("select * from users where email=?");
			pst.setString(1, email);
	   
		    ResultSet rs=pst.executeQuery();
		    boolean exist=rs.next();
		    	
		    	if(exist) {
		    		RequestDispatcher rd=request.getRequestDispatcher("otpgenerator");
		    		rd.forward(request, response);
		    		
		    	}else {
		    		request.setAttribute("msg", "Email not found");
		    		RequestDispatcher rd=request.getRequestDispatcher("forgotpass.jsp");
		    		rd.forward(request, response);
		    	}
		    	
		    	
		}catch(Exception e) {
			e.printStackTrace();
		}
	}
	}


