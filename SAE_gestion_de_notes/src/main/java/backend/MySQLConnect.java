package backend;

import java.sql.Connection;
import java.sql.DriverManager;

public class MySQLConnect {
	private static String url = "jdbc:mysql://localhost:3306/db_sae";
	private static String utilisateur = "root";
	private static String motDePasse = "";
	private static Connection connexion = null;
	
	public static Connection getConnection() {
		try {
			// On cree la connexion si elle n'existe pas ou qu'elle est ferme
			if (connexion==null || connexion.isClosed()) {
				// Chargement du driver et initiation d'une connexion avec le SGBD
				Class.forName("com.mysql.cj.jdbc.Driver");
				connexion = DriverManager.getConnection(url, utilisateur, motDePasse);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return connexion;
	}
}
