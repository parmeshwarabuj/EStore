package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteProductDAO {
public int deleterpro(String pid) {
	int row=0;
	try {
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstm=conn.prepareStatement("delete from products where PCODE=?");
		prstm.setString(1,pid);
		row=prstm.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
		
	}
	return row;
}
}
