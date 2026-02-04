package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import backend.DbConnect;

public class Note {
	private int idUser;	// id etudiant
	private int idMod;
	private double valeur;
	
	private Module mod;	// pour l'affichage
	private Etudiant etu;	// pour l'affichage
	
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
	public Module getMod() {return this.mod;}
	public Etudiant getEtu() {return this.etu;}
	
	public void setIdUser(int id) {this.idUser = id;}
	public void setIdMod(int id) {this.idMod = id;}
	public void setValeur(double val) {this.valeur = val;}
	public void setMod(Module mod) {this.mod = mod;}
	public void setEtu(Etudiant etu) {this.etu = etu;}
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "INSERT INTO Note VALUES(?, ?, ?);";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idMod);
			ps.setInt(2, this.idUser);
			ps.setDouble(3, this.valeur);
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void update() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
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
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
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
	static public ArrayList<Note> listerParSem(int idUser, String semestre) {
		ArrayList<Note> listeNotes = new ArrayList<Note>();
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Note LEFT JOIN Module USING(idMod) WHERE idUser=?";
		
		// si on veut un semestre spécifique
		if (semestre != null && !semestre.equals("Tous")) {
	        sql += " AND semestre=?";
	    }
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            if (semestre != null && !semestre.equals("Tous")) {
                ps.setString(2, semestre);
            }
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
            	Note n = new Note(idUser, rs.getInt("idMod"), rs.getDouble("valeur"));
            	n.setMod(new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre")));
            	n.setEtu(Etudiant.trouver(idUser));
                listeNotes.add(n);
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return listeNotes;
	}
	
	static public ArrayList<Note> listerParMod(int idEns, String idMod) {
		ArrayList<Note> listeNotes = new ArrayList<Note>();
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Note LEFT JOIN Module USING(idMod) LEFT JOIN Enseigner USING(idMod) WHERE Enseigner.idUser=? ";
		
		// si on veut un semestre spécifique
		int idModSelect = 0;
		try {
			idModSelect = Integer.parseInt(idMod);
		} catch (Exception e) {}
		if (idModSelect != 0) {
	        sql += "AND idMod=? ";
	    }
		
		sql += "ORDER BY nomMod";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, idEns);
			if (idModSelect != 0) {
                ps.setInt(2, idModSelect);
            }
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
            	Note n = new Note(rs.getInt("idUser"), rs.getInt("idMod"), rs.getDouble("valeur"));
            	n.setMod(new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre")));
            	n.setEtu(Etudiant.trouver(rs.getInt("idUser")));
                listeNotes.add(n);
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return listeNotes;
	}
	
	static public ArrayList<Note> listerParSpeSemMod(String idSpe, String semestre, String idMod) {
		ArrayList<Note> listeNotes = new ArrayList<Note>();
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Note LEFT JOIN Module USING(idMod) LEFT JOIN SpeMod USING(idMod) LEFT JOIN Specialite USING(idSpe) WHERE 1=1";
		
		// requete selon spe, semestre et module sélectionné
		if (idMod != null && !idMod.equals("Tous")) {
	        sql += " AND idMod=?";
	    }
	    if (semestre != null && !semestre.equals("Tous")) {
	        sql += " AND semestre=?";
	    }
	    if (idSpe != null && !idSpe.equals("Tous")) {
	        sql += " AND idSpe=?";
	    }
		
		// trie selon spe, semestre et mod
		sql += " ORDER BY idSpe, semestre, idMod";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            int index = 1;
            if (idMod != null && !idMod.equals("Tous")) {
	            ps.setInt(index++, Integer.parseInt(idMod));
    	    }
    	    if (semestre != null && !semestre.equals("Tous")) {
                ps.setString(index++, semestre);
    	    }
    	    if (idSpe != null && !idSpe.equals("Tous")) {
	            ps.setInt(index++, Integer.parseInt(idSpe));
    	    }
            
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
            	Note n = new Note(rs.getInt("idUser"), rs.getInt("idMod"), rs.getDouble("valeur"));
            	n.setMod(new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre")));
            	n.setEtu(Etudiant.trouver(rs.getInt("idUser")));
                listeNotes.add(n);
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return listeNotes;
	}
	
	static public int nbModulesSuivis(int idUser, String semestre) {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Note LEFT JOIN Module USING(idMod) WHERE idUser=?";
		
		if (semestre != null && !semestre.equals("Tous")) {
	        sql += " AND semestre=?";
	    }
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            if (semestre != null && !semestre.equals("Tous")) {
                ps.setString(2, semestre);
    	    }
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) return rs.getInt("total");
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return 0;
	}
	
	static public int nbModulesValides(int idUser, String semestre) {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Note LEFT JOIN Module USING(idMod) WHERE idUser=? AND valeur>=10";
		
		if (semestre != null && !semestre.equals("Tous")) {
	        sql += " AND semestre=?";
	    }
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            if (semestre != null && !semestre.equals("Tous")) {
                ps.setString(2, semestre);
    	    }
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) return rs.getInt("total");
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return 0;
	}
	
	static public double calculerMoyenne(int idUser, String semestre) {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT AVG(valeur) AS moyenne FROM Note LEFT JOIN Module USING(idMod) WHERE idUser=?";
		
		if (semestre != null && !semestre.equals("Tous")) {
	        sql += " AND semestre=?";
	    }
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            if (semestre != null && !semestre.equals("Tous")) {
                ps.setString(2, semestre);
    	    }
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) return rs.getDouble("moyenne");
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return 0;
	}

	static public int compterNotes() {		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Note";
		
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

	public static Map<String, Double> statsNotesParSpeSemMod(String idSpe, String semestre, String idMod) {
		ArrayList<Note> listeNotes = Note.listerParSpeSemMod(idSpe, semestre, idMod);
		
		// Calcul des stats
	    double somme = 0;
	    double nbValides = 0;
	    double total = listeNotes.size();

	    for (Note n : listeNotes) {
	        somme += n.getValeur();
	        if (n.getValeur() >= 10) {
	            nbValides++;
	        }
	    }
	    
	    // On stocke tout dans une Map pour un accès facile
	    Map<String, Double> stats = new HashMap<>();
	    stats.put("moyenne", total > 0 ? somme / total : 0.0);
	    stats.put("nbNotes", total);
	    stats.put("nbNotesValides", nbValides);
	    stats.put("tauxReussite", total > 0 ? (nbValides / total) * 100 : 0.0);

	    return stats;
	}

	static public Note trouver(int idUser, int idMod) {		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Note WHERE idUser=? AND idMod=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ps.setInt(2, idMod);
            ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				return new Note(rs.getInt("idUser"), rs.getInt("idMod"), rs.getDouble("valeur"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
}
