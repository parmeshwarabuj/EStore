package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Com.AdminBean.CustomerBean;
import Com.DAO.CustomerRegisterDAO;
@WebServlet("/creg")
public class CustomerRegisterServlet extends HttpServlet {
public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	CustomerBean cb=new CustomerBean();
	cb.setUname(req.getParameter("uname"));
	cb.setPwd(req.getParameter("upwd"));
	cb.setFname(req.getParameter("fname"));
	cb.setLname(req.getParameter("lname"));
	cb.setAddr(req.getParameter("addr"));
	cb.setMid(req.getParameter("mail"));
	cb.setPhno(req.getParameter("mobi"));
	int row=new CustomerRegisterDAO().cRegister(cb);
	if(row>0) {
		req.setAttribute("msg", "Registration Completed Successfully...!!!");
		req.getRequestDispatcher("CustomerRegister.jsp").forward(req, res);
		
	}else {
		req.setAttribute("msg", "Registration Not Completed ...!!!");
		req.getRequestDispatcher("CustomerRegister.jsp").forward(req, res);
	}
	
}
}
