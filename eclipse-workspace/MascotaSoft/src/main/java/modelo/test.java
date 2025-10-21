package modelo;

public class test {

	public static void main(String[] args) {

		Conexion test = new Conexion();

		if (test.conectarBD() != null) {
			System.out.println("Conectada a la base de datos");
		} else {
			System.out.println("No conectada a la base de datos");

		}

	}

}
