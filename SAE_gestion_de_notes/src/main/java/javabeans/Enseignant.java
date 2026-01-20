package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import backend.MySQLConnect;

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
	public ArrayList<Module> listerModules() {
		ArrayList<Module> listeModule = new ArrayList<Module>();
		
		// Recupere connexion bdd
        Connection connexion = MySQLConnect.getConnection();
        String sql = "SELECT * FROM Module JOIN Enseigner USING(idMod) WHERE idUser = ?";
                     
        // cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, this.idUser);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                listeModule.add(new Module(rs.getInt("idMod"), rs.getString("nom"), 
                		rs.getString("semestre")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listeModule;
	}
	
	public double calculerMoyenneModule(int idMod) {
        double moyenne = 0;
        
        // Recupere connexion bdd
        Connection connexion = MySQLConnect.getConnection();
        String sql = "SELECT AVG(valeur) AS res FROM Note WHERE idMod = ?";
        
        // cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idMod);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                moyenne = rs.getDouble("res");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return moyenne;
    }
}
