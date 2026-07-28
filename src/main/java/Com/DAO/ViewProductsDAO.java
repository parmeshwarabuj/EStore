package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import Com.AdminBean.ProductBean;

public class ViewProductsDAO {
	ArrayList <ProductBean> al=new ArrayList<>();
public ArrayList<ProductBean> viewProduct(){
	try {
		Connection conn= DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("select * from Products");
		ResultSet rs=prstmt.executeQuery();
		while(rs.next()) {
			ProductBean pr=new ProductBean();
			pr.setPcode(rs.getString(1));
			pr.setPname(rs.getString(2));
			pr.setPcompy(rs.getString(3));
			pr.setPrice(rs.getString(4));
			pr.setQty(rs.getString(5));
			al.add(pr);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return al;
}
}
