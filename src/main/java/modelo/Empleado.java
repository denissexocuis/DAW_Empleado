package modelo;

import java.io.Serializable;

//JB
public class Empleado implements Serializable{
    
    private static final long serialVersionUID = 1L;
	private int idP;
    private String nombre;
    private String paterno;
    private String materno;

    public Empleado() {
    }

    public Empleado(int idP) {
        this.idP = idP;
    }

    public Empleado(String nombre, String paterno, String materno) {
        this.nombre = nombre;
        this.paterno = paterno;
        this.materno = materno;
        
    }

    public Empleado(int idP, String nombre, String paterno, String materno) {
        this.idP = idP;
        this.nombre = nombre;
        this.paterno = paterno;
        this.materno = materno;
       
    }

    public int getIdEmpleado() {
        return idP;
    }

    public void setIdEmpleado(int idP) {
        this.idP = idP;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }
    
    public String getPaterno() {
        return paterno;
    }

    public void setPaterno(String paterno) {
        this.paterno = paterno;
    }
    
    public String getMaterno() {
        return materno;
    }

    public void setMaterno(String materno) {
        this.materno = materno;
    }

    @Override
	public String toString(){
		return "Empleado: " + idP + " " + nombre + " " + paterno + " " + materno;
		
    }
    
}
