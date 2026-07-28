package Com.Estore.Servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.ProductBean;
import Com.DAO.UpdateProductDAO;
@WebServlet("/pupdate")
public class UpdateProductServlet extends HttpServlet{
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session=req.getSession(false);
		if(session==null) {
			System.out.println("Session Expired !!!!");
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}
		else {
			String pcode=req.getParameter("pcode");
			ArrayList<ProductBean> al=(ArrayList<ProductBean> )session.getAttribute("productlist");
			ProductBean pb=null;
			Iterator i=al.iterator();
			while(i.hasNext()) {
				pb=(ProductBean) i.next();
				if(pcode.equals(pb.getPcode())) {
					break;
				}
				
			}
			pb.setPrice(req.getParameter("pprice"));
			pb.setQty(req.getParameter("pqty"));
			int row=UpdateProductDAO.updateProduct(pb);
			if(row>0) {
				req.setAttribute("msg","Product Record Updated");
				req.getRequestDispatcher("Updatedproduct.jsp").forward(req, res);
			}else {
				req.setAttribute("msg","Product Record Not  Updated");
				req.getRequestDispatcher("Updatedproduct.jsp").forward(req, res);
			}
			
		
	}}
}
