package Com.Estore.Servlet;

import javax.servlet.ServletRequestAttributeEvent;
import javax.servlet.ServletRequestAttributeListener;
import javax.servlet.ServletRequestEvent;
import javax.servlet.ServletRequestListener;
import javax.servlet.annotation.WebListener;

//@WebListener
public class RequestListenr implements ServletRequestListener,ServletRequestAttributeListener {
public void requestInitialized(ServletRequestEvent sre) {
	System.out.println("Request Listenre Initialized");
	System.out.println("Application Deployed Into: "+sre.getServletRequest().getServerName());
}
public void requestDestroyed(ServletRequestEvent sre) {
	System.out.println("Destroyed Request Object");
}
public void attributeAdded(ServletRequestAttributeEvent sra) {
	System.out.println("Attribute Added ON Request Object");
	System.out.println("Attribute Name: "+sra.getName());
}
public void attributeRemoved(ServletRequestAttributeEvent sra) {
	System.out.println("Attribute Remove from RequestListener");
}
	
}
