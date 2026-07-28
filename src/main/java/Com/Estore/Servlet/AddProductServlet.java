package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.ProductBean;
import Com.DAO.AddProductDAO;
@WebServlet("/aps")
public class AddProductServlet  extends HttpServlet{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		HttpSession session=req.getSession(false);
		if(session==null) {
			req.getRequestDispatcher("AdminLogin.html").forward(req, res);
		}else {
			ProductBean pr=new ProductBean();
			pr.setPcode(req.getParameter("pcode"));
			pr.setPname(req.getParameter("pname"));
			pr.setPcompy(req.getParameter("pcompy"));
			pr.setPrice(req.getParameter("pprice"));
			pr.setQty(req.getParameter("paty"));
			int row=new AddProductDAO().insertProduct(pr);
			if(row>0) {
				req.setAttribute("msg", "Product Added Successfully...!!!");
				req.getRequestDispatcher("Addproduct.jsp").forward(req, res);
				
			}else {
				req.setAttribute("msg", "Product Added Failed");
				req.getRequestDispatcher("Addproduct.jsp").forward(req, res);
				;
			}
		}
		
	}

}
