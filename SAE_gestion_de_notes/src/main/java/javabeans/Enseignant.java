package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.DbConnect;

public class Enseignant extends Utilisateur {
	// constructeurs
	public Enseignant() {
		super();
		setRole("enseignant");
	}
	
	public Enseignant(int id, String nom, String prenom, String username, String password) {
		super(id, nom, prenom, username, password, "enseignant");
	}
	
	// methodes specifiques
	static public int compterEnseignants() {		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Utilisateur WHERE role='enseignant'";
		
		// cree Statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			if (rs.next()) {
				return rs.getInt("total");
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 0;
	}
}
