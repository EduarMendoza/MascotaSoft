package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion { //define  la clase
	public static Connection conectarBD() { // método estático que devuelve un objeto Connection
		Connection conexion = null; // aqui se declara la variable donde se guardará la conexión
		String url = "jdbc:mysql://localhost:3306/mascota_soft";//dirección de la base de datos , jbdc para mysql,el servidor esta en el puerto de mysql y nombre de la base de datos
		String usuario = "root"; //nombre de ususario en mysql
		String contraseña = "Maried081993";//clave de usuario en mysql 

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");//carga el driver de MySQL en memoria 
			conexion = DriverManager.getConnection(url, usuario, contraseña);//intenta abrir la conexión con esos parámetros
			System.out.println("Conexión exitosa a la base de datos.");//aqui se imprime si la coneccion fue exitosa
			// desde aqui inicia el manejo de errores
		} catch (ClassNotFoundException e) { //error si no encuentra el driver JDBC de MySQL
			System.err.println(" Driver JDBC no encontrado: " + e.getMessage()); //error si falla el usuario, contraseña, URL o la base de datos no existe
		} catch (SQLException e) {
			System.err.println(" Error de conexión: " + e.getMessage());// impresion por consola
		}

		return conexion;  //retorna los parametros dados al obejto conexion
	}

    public static Connection getConnection() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}
