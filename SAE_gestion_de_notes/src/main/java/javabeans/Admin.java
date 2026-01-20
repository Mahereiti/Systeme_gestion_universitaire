package javabeans;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.MySQLConnect;

public class Admin extends Utilisateur {
	// constructeurs
	public Admin() {
		super();
		setRole("admin");
	}
	
	public Admin(int id, String nom, String prenom, String username, String password) {
		super(id, nom, prenom, username, password, "admin");
	}
		
	// methodes specifiques
	public void inscrireEtu(Etudiant etu) {
		etu.insert();
	}
	
    public void affecterModuleEnseignant(int idUser, int idMod) {
    	Enseigner ens = new Enseigner(idUser, idMod);
        ens.insert();
    }
	
	static public ArrayList<Etudiant> listerEtudiants() {
		ArrayList<Etudiant> listeEtu = new ArrayList<Etudiant>();
		
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT idUser FROM Etudiant";
		
		// cree Statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			// on ajoute l'etudiant
			while (rs.next()) {
				listeEtu.add(Etudiant.trouver(rs.getInt("idUser")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeEtu;
	}
	
}
