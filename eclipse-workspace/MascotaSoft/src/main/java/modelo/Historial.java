package modelo;

import java.sql.Date;

public class Historial {

    private int id_historial;
    private String accion;
    private Date createat;
    private int idusuario;
    private String descripcion;

    public Historial() {
        super();
    }

    public Historial(int id_historial, String accion, Date createat, int idusuario, String descripcion) {
        super();
        this.id_historial = id_historial;
        this.accion = accion;
        this.createat = createat;
        this.idusuario = idusuario;
        this.descripcion = descripcion;
    }

    public int getId_historial() {
        return id_historial;
    }

    public void setId_historial(int id_historial) {
        this.id_historial = id_historial;
    }

    public String getAccion() {
        return accion;
    }

    public void setAccion(String accion) {
        this.accion = accion;
    }

    public Date getCreateat() {
        return createat;
    }

    public void setCreateat(Date createat) {
        this.createat = createat;
    }

    public int getIdusuario() {
        return idusuario;
    }

    public void setIdusuario(int idusuario) {
        this.idusuario = idusuario;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }
}
