package Com.Estore.Servlet;



import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpSessionEvent;

import Com.AdminBean.AdminBean;
import Com.DAO.AdminLoginDao;
@WebServlet("/eAdminLogin")
public class AdminLoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
			AdminBean ab=new AdminLoginDao().adminLogin(req.getParameter("uname"), req.getParameter("upwd"));
			if(ab==null) {
				req.getRequestDispatcher("AdminLogin.html").forward(req, res);
				
			}else {
				HttpSession session=req.getSession();
				session.setAttribute("adminbean", ab);
				req.getRequestDispatcher("AdminHome.jsp").forward(req, res);
				
			}
	}

}
