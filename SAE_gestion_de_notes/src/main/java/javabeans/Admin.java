package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import backend.DbConnect;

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
    
    public static List<Map<String, Object>> getStatsDashboard() {
        List<Map<String, Object>> listeStats = new ArrayList<>();
        String sql = "SELECT nomSpe, annee, COUNT(idUser) AS nbEtu FROM Specialite "
                + "JOIN Etudiant USING(idSpe) GROUP BY nomSpe, annee ORDER BY nomSpe, annee";
        
		// Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
        	ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> ligne = new HashMap<>();
                ligne.put("nomSpe", rs.getString("nomSpe"));
                ligne.put("annee", rs.getString("annee"));
                ligne.put("nbEtu", rs.getInt("nbEtu"));
                listeStats.add(ligne);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listeStats;
    }
}
