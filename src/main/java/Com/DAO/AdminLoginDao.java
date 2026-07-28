package Com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Com.AdminBean.AdminBean;

public class AdminLoginDao {

	public AdminBean adminLogin(String userName,String Password) {
		AdminBean ad=new AdminBean();
		
		
		try {
			Connection conn=DB_Connect.getcon();
			PreparedStatement prstmt=conn.prepareStatement("select * from admin where uname=? and upwd=?");
			prstmt.setString(1, userName);
			prstmt.setString(2, Password);
			ResultSet rs=prstmt.executeQuery();
			if(rs.next()) {
				
				ad.setU_name(rs.getString(1));
				ad.setU_pwd(rs.getString(2));
				ad.setA_fname(rs.getString(3));
				ad.setA_lname(rs.getString(4));
				ad.setU_name(rs.getString(5));
				ad.setA_mid(rs.getString(6));
				ad.setA_phno(rs.getString(7));
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return ad;
	}
}
