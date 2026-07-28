package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.ProductBean;
import Com.DAO.BuyProductServletDAO;
@WebServlet("/buypr")
public class BuyProductServlet extends HttpServlet {
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	HttpSession session=req.getSession(false);
    	
    	
    	if(session==null) {
    		req.getRequestDispatcher("customerLoginServerlet.jsp").forward(req, res);
    	}else {
		ProductBean pb=new BuyProductServletDAO().buyProduct(req.getParameter("pcode"));
		System.out.print(req.getParameter("pcode"));
		if(pb==null) {
			req.setAttribute("msg", "Product Not Available");
			req.getRequestDispatcher("CustViewProduct.jsp").forward(req, res);
		}else {
			req.setAttribute("bpb", pb);
			req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
		}
	}

}}
