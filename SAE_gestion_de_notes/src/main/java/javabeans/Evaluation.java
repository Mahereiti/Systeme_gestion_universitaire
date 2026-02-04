package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.DbConnect;

// Classe des évaluations effectuées par les étudiants
public class Evaluation {
	private int idUser;		// id Etudiant
	private int idMod;
	private int qualiteSupport;	// 1 à 5
	private int qualiteEquipe;	// 1 à 5
	private int tempsTravail;	// 1 à 5
	private String commentaire;
	
	// constructeurs
	public Evaluation() {}
	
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
		Connection connexion = DbConnect.getConnection();
		String sql = "INSERT INTO Evaluation VALUES(?, ?, ?, ?, ?, ?)";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idMod);
			ps.setInt(2, this.idUser);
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
		Connection connexion = DbConnect.getConnection();
		String sql = "UPDATE Evaluation SET qualiteSupport=?, qualiteEquipe=?, tempsTravail=?,"
				+ " commentaire=?  WHERE idUser=? AND idMod=?";
		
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
		Connection connexion = DbConnect.getConnection();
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
	static public int compterEvals() {
		// Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        
        String sql = "SELECT COUNT(*) FROM Evaluation";
    	
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return 0;
    }
	
	static public ArrayList<Double> calculerStatsMod(int idMod) {
        ArrayList<Double> stats = new ArrayList<Double>();
		// Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        
        String sql = "SELECT AVG(qualiteSupport), AVG(qualiteEquipe), AVG(tempsTravail) FROM Evaluation";
    	
        if (idMod > 0) {	// un module
    		sql += " WHERE idMod=?";
    	}
    	
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
        	if (idMod > 0) ps.setInt(1, Integer.valueOf(idMod));
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                stats.add(rs.getDouble(1));
                stats.add(rs.getDouble(2));
                stats.add(rs.getDouble(3));
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return stats;
    }
	
	static public ArrayList<Double> calculerStatsModEns(int idEns, int idMod) {
        ArrayList<Double> stats = new ArrayList<Double>();
		// Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        
        String sql;
    	if (idMod > 0) {	// un module
    		sql = "SELECT AVG(qualiteSupport), AVG(qualiteEquipe), AVG(tempsTravail) " +
    				"FROM Evaluation WHERE idMod=?";
    	} else {		// tous les modules
    		sql = "SELECT AVG(qualiteSupport), AVG(qualiteEquipe), AVG(tempsTravail) " +
    				"FROM Evaluation WHERE idMod IN (SELECT idMod FROM Enseigner WHERE idUser=?)";
    	}
    	
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
        	if (idMod > 0) ps.setInt(1, Integer.valueOf(idMod));
        	else ps.setInt(1,  idEns);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                stats.add(rs.getDouble(1));
                stats.add(rs.getDouble(2));
                stats.add(rs.getDouble(3));
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return stats;
    }
	
	static public ArrayList<String> getCommentairesMod(int idMod) {
	    ArrayList<String> commentaires = new ArrayList<String>();
	    
		// Recupere connexion bdd
	    Connection connexion = DbConnect.getConnection();
	    
	    String sql;

	    if (idMod == 0) {	//Tous les commentaires des modules
	        sql = "SELECT commentaire FROM Evaluation WHERE commentaire IS NOT NULL AND commentaire != ''";
	    } else {	//Tous les commentaires d'un module
	        sql = "SELECT commentaire FROM Evaluation WHERE idMod = ? " +
	              "AND commentaire IS NOT NULL AND commentaire != ''";
	    }

	    try (PreparedStatement ps = connexion.prepareStatement(sql)) {
	        if (idMod>0) ps.setInt(1, idMod);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            commentaires.add(rs.getString("commentaire"));
	        }
	    } catch (SQLException e) { 
	    	e.printStackTrace(); 
	    }
	    return commentaires;
	}

	static public ArrayList<String> getCommentairesModEns(int idUser, int idMod) {
	    ArrayList<String> commentaires = new ArrayList<String>();
	    
		// Recupere connexion bdd
	    Connection connexion = DbConnect.getConnection();
	    
	    String sql;

	    if (idMod == 0) {	//Tous les commentaires des modules
	        sql = "SELECT commentaire FROM Evaluation WHERE idMod IN " +
	              "(SELECT idMod FROM Enseigner WHERE idUser=?) " +
	              "AND commentaire IS NOT NULL AND commentaire != ''";
	    } else {	//Tous les commentaires d'un module
	        sql = "SELECT commentaire FROM Evaluation WHERE idMod = ? " +
	              "AND commentaire IS NOT NULL AND commentaire != ''";
	    }

	    try (PreparedStatement ps = connexion.prepareStatement(sql)) {
	        if (idMod==0) ps.setInt(1, idUser);
	        else ps.setInt(1, idMod);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            commentaires.add(rs.getString("commentaire"));
	        }
	    } catch (SQLException e) { 
	    	e.printStackTrace(); 
	    }
	    return commentaires;
	}
}
