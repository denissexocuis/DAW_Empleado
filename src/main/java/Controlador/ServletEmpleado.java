package Controlador;

import datos.EmpleadoDAO;
import modelo.Empleado;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ServletEmpleado")

public class ServletEmpleado extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
    protected void doGet(HttpServletRequest hsreq, HttpServletResponse hsres) 
    		throws ServletException, IOException {
		 List<Empleado> empleados = new EmpleadoDAO().listar();
		 System.out.println("Empleados = " + empleados);
		 hsreq.setAttribute("empleados", empleados);
		 hsreq.getRequestDispatcher("pruebita.jsp").forward(hsreq, hsres);
	}
}