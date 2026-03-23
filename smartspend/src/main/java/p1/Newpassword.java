package p1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.sun.jdi.connect.spi.Connection;

/**
 * Servlet implementation class Newpassword
 */
@WebServlet("/newpassword")
public class Newpassword extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String newpass=request.getParameter("newpass");
		String confirm=request.getParameter("confirm");
		PrintWriter out = response.getWriter();
		
		if (newpass.equals(confirm)) {
			HttpSession session=request.getSession();
			String email=(String) session.getAttribute("email");
			try{
				Class.forName("oracle.jdbc.OracleDriver");
				java.sql.Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","13112002");
		    
				PreparedStatement pst = con.prepareStatement("update users set password=? where email=?");
				pst.setString(1,newpass);
				pst.setString(2, email);
				
				pst.executeUpdate();
								
	            out.println("<h3 style='color:red;'>\"msg4\", \"your password is updated\"</h3>");
				RequestDispatcher rd = request.getRequestDispatcher("Login.html");//redirect to login page
				rd.forward(request, response);
				
			}catch(Exception e) {
				e.printStackTrace();
			}
            
		}else {
				
				request.setAttribute("msg3", "Passwords do not match");
	            RequestDispatcher rd = request.getRequestDispatcher("NewPassword.jsp");
	            rd.forward(request, response);
				}
			
		
	}

}
