package datos;

import java.sql.*;
import java.util.*;
import modelo.Empleado;

public class EmpleadoDAO {

    private static final String selectSQL = "SELECT idP, (nombre).nomPila, (nombre).paterno, (nombre).materno"
            + " FROM cliente";

    public List<Empleado> listar() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        Empleado emp = null;
        List<Empleado> empleados = new ArrayList<>();
        try {
            conn = Conexion.getConnection();
            ps = conn.prepareStatement(selectSQL);
            rs = ps.executeQuery();
            
            while (rs.next()) {
                int idEmpleado = rs.getInt("idP");
                String nombre = rs.getString("nomPila");
                String paterno = rs.getString("paterno");
                String materno = rs.getString("materno");
                emp = new Empleado(idEmpleado, nombre, paterno, materno);
                empleados.add(emp);
            }
        } catch (SQLException ex) {
            ex.printStackTrace(System.out);
        } finally {
            assert rs != null;
            Conexion.close(rs);
            Conexion.close(ps);
            Conexion.close(conn);
        }
        return empleados;
    }
}

