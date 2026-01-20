package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import backend.MySQLConnect;

public class Etudiant extends Utilisateur {
	private String ine;
	private int idSpe;
	
	// constructeurs
	public Etudiant() {
		super();
		setRole("etudiant");
	}
	
	public Etudiant(int id, String nom, String prenom, String username, String password, String ine, int idSpe) {
		super(id, nom, prenom, username, password, "etudiant");
		this.ine = ine;
		this.idSpe = idSpe;
	}
	
	//getters / setters
	public String getIne() {return this.ine;}
	public int getIdSpe() {return this.idSpe;}
	
	public void setIne(String ine) {this.ine = ine;}
	public void setIdSpe(int id) {this.idSpe = id;}
		
	// operations CRUD : active record
	public void insert() {
		super.insert();	// insere dans la table Utilisateur et genere idUser
		
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "INSERT INTO Etudiant VALUES(?, ?, ?)";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.setString(2, this.ine);
			ps.setInt(3, this.idSpe);
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}
	
	public void update() {
		super.update();	// met à jour table Utilisateur
		
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "UPDATE Etudiant SET ine=?, idSpe=? WHERE idUser=?";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, this.ine);
			ps.setInt(2, this.idSpe);
			ps.setInt(3, this.idUser);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "DELETE FROM Etudiant WHERE idUser=?";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		super.delete(); // supprime de la table Utilisateur
	}
	
	static public Etudiant trouver(int id) {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur INNER JOIN Etudiant USING(idUser) WHERE idUser=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery(sql);
			
			// on cree un Etudiant
			if (rs.next()) {
				Etudiant etu = new Etudiant();
				etu.setIdUser(rs.getInt("idUser"));
                etu.setNom(rs.getString("nom"));
                etu.setPrenom(rs.getString("prenom"));
                etu.setUsername(rs.getString("username"));
                etu.setPassword(rs.getString("password"));
                etu.setIne(rs.getString("ine"));
                etu.setIdSpe(rs.getInt("idSpe"));
                return etu;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}
