package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.MySQLConnect;

public class Module {
	private int idMod;
	private String nom;
	private String semestre;
	
	// constructeurs
	public Module() {}
	
	public Module(int idMod, String nom, String semestre) {
		this.idMod = idMod;
		this.nom = nom;
		this.semestre = semestre;
	}
	
	// getters/setters
	public int getIdMod() {return this.idMod;}
	public String getNom() {return this.nom;}
	public String getSemestre() {return this.semestre;}
	
	public void setIdMod(int id) {this.idMod = id;}
	public void setNom(String nom) {this.nom = nom;}
	public void setSemestre(String sem) {this.semestre = sem;}
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "INSERT INTO Module(nom, semestre) VALUES(?, ?);";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, this.nom);
			ps.setString(2, this.semestre);
			ps.executeUpdate();
			
			// récupère l'id généré par MySQL
			ResultSet rs = ps.getGeneratedKeys();
			if (rs.next()) {
				this.idMod = rs.getInt(1);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void update() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "UPDATE Module SET nom=?, semestre=? WHERE idMod=?;";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, this.nom);
			ps.setString(2, this.semestre);
			ps.setInt(3, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "DELETE FROM Module WHERE idMod=?;";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public static Module trouver(int id) {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT * FROM Module WHERE idMod=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				return new Module(rs.getInt("idMod"), rs.getString("nom"), rs.getString("semestre"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	static public ArrayList<Module> toutTrouver() {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT * FROM Module";
		
		// cree statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			while (rs.next()) {
				listeMod.add(new Module(rs.getInt("idMod"), rs.getString("nom"), rs.getString("semestre")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeMod;
	}
}
