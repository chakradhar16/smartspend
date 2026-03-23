package p1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet implementation class VerifyOtp
 */
@WebServlet("/verifyotp")
public class VerifyOtp extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String enteredotp=request.getParameter("enteredotp");
		HttpSession session=request.getSession();
		String otp=(String)session.getAttribute("otp");
		
		try {
			if(otp.equals(enteredotp)) {
				RequestDispatcher rd=request.getRequestDispatcher("NewPassword.jsp");
				rd.forward(request, response);
			}else{
				request.setAttribute("msg2", "You entered wrong otp");
		    		RequestDispatcher rd=request.getRequestDispatcher("EnterOtp.jsp");
		    		rd.forward(request, response);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

}
