	package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import Com.AdminBean.CustomerBean;

public class CustomerRegisterDAO {
public int cRegister(CustomerBean cb) {
	int row=0;
	try {
		Connection con=DB_Connect.getcon();
		PreparedStatement prstmt=con.prepareStatement("insert into ccustomers values(?,?,?,?,?,?,?)");
		prstmt.setString(1, cb.getUname());
		prstmt.setString(2, cb.getPwd());
		prstmt.setString(3, cb.getFname());
		prstmt.setString(4, cb.getLname());
		prstmt.setString(5, cb.getAddr());
		prstmt.setString(6, cb.getMid());
		prstmt.setString(7, cb.getPhno());
		row=prstmt.executeUpdate();
	}catch(Exception e) {
		e.printStackTrace();
	}
	return row;
}
}
