package javabeans;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import backend.MySQLConnect;

public abstract class Utilisateur {
	protected int idUser;
	protected String nom;
	protected String prenom;
	protected String username;
	protected String password;
	protected String role;
	
	// constructeurs
	public Utilisateur() {}
	
	public Utilisateur(int id, String nom, String prenom, String username, String password, String role) {
		this.idUser = id;
		this.nom = nom;
		this.prenom = prenom;
		this.username = username;
		this.password = password;
		this.role = role;
	}
	
	//getters / setters
	public int getIdUser() {return this.idUser;}
	public String getNom() {return this.nom;}
	public String getPrenom() {return this.prenom;}
	public String getUsername() {return this.username;}
	public String getPassword() {return this.password;}
	public String getRole() {return this.role;}
	
	public void setIdUser(int id) {this.idUser = id;}
	public void setNom(String nom) {this.nom = nom;}
	public void setPrenom(String prenom) {this.prenom = prenom;}
	public void setUsername(String username) {this.username = username;}
	public void setPassword(String password) {this.password = password;}
	public void setRole(String role) {this.role = role;}
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "INSERT INTO Utilisateur(nom, prenom, username, password, role) VALUES (?, ?, ?, ?, ?)";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, this.nom);
			ps.setString(2, this.prenom);
			ps.setString(3, this.username);
			ps.setString(4, this.password);
			ps.setString(5, this.role);
			ps.executeUpdate();
			
			// récupère l'id généré par MySQL
			ResultSet rs = ps.getGeneratedKeys();
			if (rs.next()) {
				this.idUser = rs.getInt(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void update() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "UPDATE Utilisateur SET nom=?, prenom=?, username=?, password=?, role=? WHERE idUser=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, this.nom);
			ps.setString(2, this.prenom);
			ps.setString(3, this.username);
			ps.setString(4, this.password);
			ps.setString(5, this.role);
			ps.setInt(6, this.idUser);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "DELETE FROM Utilisateur WHERE idUser=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	// methodes specifiques
	public static Utilisateur seConnecter(String login, String pwd) {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur WHERE username=? AND password=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, login);
			ps.setString(2, pwd);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				int id = rs.getInt("idUser");
				String role = rs.getString("role");
				String nom = rs.getString("nom");
				String prenom = rs.getString("prenom");
				
				switch(role) {
				case ("admin"):
					return new Admin(id, nom, prenom, login, pwd);
				case ("enseignant"):
					return new Enseignant(id, nom, prenom, login, pwd);
				case ("etudiant"):
					return Etudiant.trouver(id);
				}
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
        return null;
	}
}
