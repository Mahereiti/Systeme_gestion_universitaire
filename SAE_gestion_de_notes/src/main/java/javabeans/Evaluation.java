package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.MySQLConnect;

// Classe des évaluations effectuées par les étudiants
public class Evaluation {
	private int idUser;		// id Etudiant
	private int idMod;
	private int qualiteSupport;
	private int qualiteEquipe;
	private int tempsTravail;
	private String commentaire;
	
	// constructeurs
	public Evaluation() {
		this.idUser = 0;
		this.idMod = 0;
		this.qualiteSupport = 0;
		this.qualiteEquipe = 0;
		this.tempsTravail = 0;
		this.commentaire = "";
	}
	
	public Evaluation(int idUser, int idMod, int qSupport, int qEquipe, int temps, String comm) {
		this.idUser = idUser;
		this.idMod = idMod;
		this.qualiteSupport = qSupport;
		this.qualiteEquipe = qEquipe;
		this.tempsTravail = temps;
		this.commentaire = comm;
	}
	
	// getters/setters
	public int getIdUser() {return this.idUser;}
	public int getIdMod() {return this.idMod;}
	public int getQualiteSupport() {return this.qualiteSupport;}
	public int getQualiteEquipe() {return this.qualiteEquipe;}
	public int getTempsTravail() {return this.tempsTravail;}
	public String getCommentaire() {return this.commentaire;}
	
	public void setIdUser(int id) {this.idUser = id;}
	public void setIdMod(int id) {this.idMod = id;}
	public void setQualiteSupport(int qSupport) {this.qualiteSupport = qSupport;}
	public void setQualiteEquipe(int qEquipe) {this.qualiteEquipe = qEquipe;}
	public void setTempsTravail(int temps) {this.tempsTravail = temps;}
	public void setCommentaire(String comm) {this.commentaire = comm;}
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "INSERT INTO Evaluation VALUES(?, ?, ?, ?, ?, ?)";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.setInt(2, this.idMod);
			ps.setInt(3, this.qualiteSupport);
			ps.setInt(4, this.qualiteEquipe);
			ps.setInt(5, this.tempsTravail);
			ps.setString(6, this.commentaire);
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void update() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "UPDATE Evaluation SET qualiteSupport=? AND qualiteEquipe=? AND tempsTravail=? "
				+ "AND tempsTravail=?  WHERE idUser=? AND idMod=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.qualiteSupport);
			ps.setInt(2, this.qualiteEquipe);
			ps.setInt(3, this.tempsTravail);
			ps.setString(4, this.commentaire);
			ps.setInt(5, this.idUser);
			ps.setInt(6, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "DELETE FROM Evaluation WHERE idUser=? AND idMod=?";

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
	static public ArrayList<Evaluation> trouverParModule(int idMod) {
		ArrayList<Evaluation> listeEval = new ArrayList<Evaluation>();
		
		// Recupere connexion bdd
		Connection connexion = MySQLConnect.getConnection();
		String sql = "SELECT * FROM Evaluation WHERE idMod=?";
		
		// cree statement et exécute la requete
		try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			if (rs.next()) {
				Evaluation eval = new Evaluation();
				eval.setIdUser(rs.getInt("idUser"));
				eval.setIdMod(rs.getInt("idMod"));
				eval.setQualiteSupport(rs.getInt("qualiteSupport"));
				eval.setQualiteEquipe(rs.getInt("qualiteEquipe"));
				eval.setTempsTravail(rs.getInt("tempsTravail"));
				eval.setCommentaire(rs.getString("commentaire"));
				listeEval.add(eval);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeEval;
	}
}
