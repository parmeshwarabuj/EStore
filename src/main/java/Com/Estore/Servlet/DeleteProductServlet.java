package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.DAO.DeleteProductDAO;
@WebServlet("/pdelete")
public class DeleteProductServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session=req.getSession(false);
		if(session==null) {
			System.out.println("Session Expired !!!!");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}else {
			int row=new DeleteProductDAO().deleterpro(req.getParameter("pcode"));
			if(row>0) {
				req.setAttribute("data", "Product Deleted");
				req.getRequestDispatcher("DeleterProduct.jsp").forward(req, res);
			}else {
				req.setAttribute("data", "Product Not Deleted");
				req.getRequestDispatcher("DeleterProduct.jsp").forward(req, res);
			}
			
		}

}
}
