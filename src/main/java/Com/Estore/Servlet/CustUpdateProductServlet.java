package Com.Estore.Servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import Com.AdminBean.ProductBean;
import Com.DAO.UpdateProductServletDAO;
@WebServlet("/buyProduct")
public class CustUpdateProductServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	HttpSession session=req.getSession(false);
    	
    	
    	if(session==null) {
    		req.getRequestDispatcher("customerLoginServerlet.jsp").forward(req, res);
    	}else {
    		int availableQty = Integer.parseInt(req.getParameter("avqty"));
    		int requiredQty = Integer.parseInt(req.getParameter("reqnod"));

    		if(requiredQty > availableQty)
    		{
    		    req.setAttribute("msg", "Required Quantity is greater than Available Quantity.");

    		   // req.setAttribute("bpb", pb);

    		    req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
    		    return;
    		}

    		// Continue purchase process here
    		// Update product quantity
    		// Insert order/cart details
        int row = new UpdateProductServletDAO().updateProduct(
                req.getParameter("pcode"),
                req.getParameter("reqnod"));
        System.out.println(  req.getParameter("pcode")+" "+ req.getParameter("reqnod"));

        if (row> 0) {

         
        	int aqty=Integer.parseInt(req.getParameter("avqty"));
        	
            double price = Double.parseDouble(req.getParameter("cpprice"));
            int qty = Integer.parseInt(req.getParameter("reqnod"));
            double total = price * qty;

            req.setAttribute("totalPrice", total);
            req.setAttribute("msg", "Your Order is Placed Successfully!!!");
            req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);

        } else {

            req.setAttribute("msg", "Your Order Failed!!!");
            req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
        }
    }
}
}
