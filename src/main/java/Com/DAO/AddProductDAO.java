package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import Com.AdminBean.ProductBean;

public class AddProductDAO {
public int insertProduct(ProductBean pr) {
	int row=0;
	try {
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("insert into products values(?,?,?,?,?)");
		prstmt.setString(1, pr.getPcode());
		prstmt.setString(2, pr.getPname());
		prstmt.setString(3, pr.getPcompy());
		prstmt.setString(4, pr.getPrice());
		prstmt.setString(5,pr.getQty());
		row=prstmt.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
	}
	return row;
}
}
