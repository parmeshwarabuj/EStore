package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProductServletDAO {
public int updateProduct(String pcode,String require) {
	int row=0;
	try {
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("update products set pqty=pqty-? where pcode=?");
		prstmt.setString(1, require);
		prstmt.setString(2, pcode);
		row=prstmt.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
	}
	return row;
}
}
