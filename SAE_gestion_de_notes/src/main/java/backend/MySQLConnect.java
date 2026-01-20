package backend;

import java.io.InputStream;
import java.net.URL;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

// Classe qui gere la connexion à la bdd SQLite
public class MySQLConnect {
	private static Connection connexion = null;
	
	public static Connection getConnection() {
	    try {
	    	// on cree la connexion que si elle n'existe pas ou si elle a ete fermee
	        if (connexion == null || connexion.isClosed()) {
	        	// chargement du driver
	        	Class.forName("org.sqlite.JDBC");
	            
	            // on recupere la localisation du fichier sae.db
	            URL url = MySQLConnect.class.getClassLoader().getResource("sae.db");
	            if (url == null) return null;

	            // recupere chemin de la bdd et on se connecte
	            String path = url.getPath();
	            connexion = DriverManager.getConnection("jdbc:sqlite:"+path);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return connexion;
	}
}
