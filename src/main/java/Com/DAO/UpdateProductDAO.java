package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import Com.AdminBean.ProductBean;

public class UpdateProductDAO {
public static int updateProduct(ProductBean pb) {
	int row=0;
	try {
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("update products set PPRICE=?,PQTY=? where PCODE=?");
		prstmt.setString(1, pb.getPrice());
		prstmt.setString(2, pb.getQty());
		prstmt.setString(3, pb.getPcode());
		row=prstmt.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
	}
	return row;
}
}
