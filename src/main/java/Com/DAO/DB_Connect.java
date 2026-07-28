package Com.DAO;

import java.sql.Connection;
import java.sql.DriverManager;


public class DB_Connect  {


static Connection conn=null;
static {
	try {
		Class.forName(DBInfo.driver);
		conn=DriverManager.getConnection(DBInfo.url,DBInfo.user,DBInfo.pwd);
	}catch(Exception e) {
		e.printStackTrace();
	}
	
}
public static Connection getcon() {
	return conn;

}
}
