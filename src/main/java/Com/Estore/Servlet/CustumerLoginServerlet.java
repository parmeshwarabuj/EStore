package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.CustomerBean;
import Com.DAO.CustomerLoginDAO;
@WebServlet("/customerLoginc")
public class CustumerLoginServerlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		CustomerBean cb=new CustomerLoginDAO().cLogin(req.getParameter("cname"), req.getParameter("cpwd"));
		System.out.println(cb);
		if(cb==null) {
			req.setAttribute("msg", "Customer Not Found...!!!");
			req.getRequestDispatcher("CustomerRegister.jsp").forward(req, res);
		}else {
			req.setAttribute("msg", "Login Successfull...!!!");
			HttpSession session=req.getSession();
			session.setAttribute("cb", cb);
			req.getRequestDispatcher("CustomerHome.jsp").forward(req, res);
		}
	}

}
