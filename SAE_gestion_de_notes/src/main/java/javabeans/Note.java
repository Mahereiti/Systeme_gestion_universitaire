package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import backend.MySQLConnect;

public class Note {
	private int idUser;	// id etudiant
	private int idMod;
	private double valeur;
	
	// constructeurs
	public Note() {}
	
	public Note(int idUser, int idMod, double val) {
		this.idUser = idUser;
		this.idMod = idMod;
		this.valeur = val;
	}
	
	// getters/setters
	public int getIdUser() {return this.idUser;}
	public int getIdMod() {return this.idMod;}
	public double getValeur() {return this.valeur;}
	
	public void setIdUser(int id) {this.idUser = id;}
	public void setIdMod(int id) {this.idMod = id;}
	public void setValeur(double val) {this.valeur = val;}
	
	// operations CRUD : active record
	public void insertNote() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "INSERT INTO Note VALUES(?, ?, ?);";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.setInt(2, this.idMod);
			ps.setDouble(3, this.valeur);
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void updateNote() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "UPDATE Note SET valeur=? WHERE idUser=? AND idMod=?;";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setDouble(1, this.valeur);
			ps.setInt(2, this.idUser);
			ps.setInt(3, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void deleteNote() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "DELETE FROM Note WHERE idUser=? AND idMod=?;";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.setInt(2, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	// methodes specifiques
	static public Note trouverNote(int idUser, int idMod) {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT valeur FROM Note WHERE idUser=? AND idMod=?;";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ps.setInt(2, idMod);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                return new Note(idUser, idMod, rs.getDouble("valeur"));
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return null;
	}
}
