package Com.AdminBean;

import java.io.Serializable;

public class AdminBean implements Serializable{
private String U_name,u_pwd, a_fname,a_lname,a_addr,a_mid,a_phno;

public AdminBean() {
	
}

public String getU_name() {
	return U_name;
}
public String getU_pwd() {
	return u_pwd;
}

public void setU_pwd(String u_pwd) {
	this.u_pwd = u_pwd;
}

public String getA_fname() {
	return a_fname;
}

public void setA_fname(String a_fname) {
	this.a_fname = a_fname;
}

public String getA_lname() {
	return a_lname;
}

public void setA_lname(String a_lname) {
	this.a_lname = a_lname;
}

public String getA_addr() {
	return a_addr;
}

public void setA_addr(String a_addr) {
	this.a_addr = a_addr;
}

public String getA_mid() {
	return a_mid;
}

public void setA_mid(String a_mid) {
	this.a_mid = a_mid;
}

public String getA_phno() {
	return a_phno;
}

public void setA_phno(String a_phno) {
	this.a_phno = a_phno;
}

public void setU_name(String u_name) {
	U_name = u_name;
}

}
