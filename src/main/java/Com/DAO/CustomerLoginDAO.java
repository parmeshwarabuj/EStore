package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Com.AdminBean.CustomerBean;

public class CustomerLoginDAO {
public CustomerBean cLogin(String uname,String pwd) {
	CustomerBean cust=null;
	try {
		Connection conn=DB_Connect.getcon();
		PreparedStatement prstmt=conn.prepareStatement("select * from ccustomers where uname=? and pwd=?");
		prstmt.setString(1, uname);
		prstmt.setString(2, pwd);
		ResultSet rs=prstmt.executeQuery();
		if(rs.next()) {
			cust=new CustomerBean(); 
			cust.setUname(rs.getString(1));
			cust.setPwd(rs.getString(2));
			cust.setFname(rs.getString(3));
			cust.setLname(rs.getString(4));
			cust.setAddr(rs.getString(5));
			cust.setMid(rs.getString(6));
			cust.setPhno(rs.getString(7));
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return cust;
}
}
