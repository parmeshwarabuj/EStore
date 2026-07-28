package Com.Estore.Servlet;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.ProductBean;
import Com.DAO.ViewProductsDAO;
@WebServlet("/viecustp")
public class ViewProductCustomerServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session=req.getSession(false);
		if(session==null) {
			System.out.println("Session Expired !!!!");
			req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
		}else {
		ArrayList<ProductBean> al=new ViewProductsDAO().viewProduct();
		
		req.setAttribute("productlist", al);
		req.getRequestDispatcher("CustViewProduct.jsp").forward(req, res);
	}
	}

}