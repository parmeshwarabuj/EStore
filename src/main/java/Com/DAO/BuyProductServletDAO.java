package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Com.AdminBean.ProductBean;

public class BuyProductServletDAO {
public ProductBean buyProduct(String pcode) {
	ProductBean pb=null;
	try {
		
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("select * from products where pcode=?");
		prstmt.setString(1,pcode);
		ResultSet rs=prstmt.executeQuery();
		if(rs.next()) {
			pb=new ProductBean();
			pb.setPcode(rs.getString(1));
			pb.setPname(rs.getString(2));
			pb.setPcompy(rs.getString(3));
			pb.setPrice(rs.getString(4));
			pb.setQty(rs.getString(5));
			
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return pb;
	
}
}
