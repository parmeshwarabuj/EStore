package Com.AdminBean;

public class ProductBean {

private String pcode,pname,pcompy,price,qty;
public ProductBean() {
	
}
public String getPcode() {
	return pcode;
}
public void setPcode(String pcode) {
	this.pcode = pcode;
}
public String getPname() {
	return pname;
}
public void setPname(String pname) {
	this.pname = pname;
}
public String getPcompy() {
	return pcompy;
}
public void setPcompy(String pcompy) {
	this.pcompy = pcompy;
}
public String getPrice() {
	return price;
}
public void setPrice(String price) {
	this.price = price;
}
public String getQty() {
	return qty;
}
public void setQty(String qty) {
	this.qty = qty;
}
@Override
public String toString() {
	return "ProductBean [pcode=" + pcode + ", pname=" + pname + ", pcompy=" + pcompy + ", price=" + price + ", qty="
			+ qty + "]";
}

}
