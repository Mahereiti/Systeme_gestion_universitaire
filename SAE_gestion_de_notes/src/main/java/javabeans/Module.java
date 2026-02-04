package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.DbConnect;

public class Module {
	private int idMod;
	private String nomMod;
	private String semestre;
	private int evalOk;
	
	private int nbEtudiants;
    private double moyenne;
    private double satisfaction;
    
	// constructeurs
	public Module() {}
	
	public Module(int idMod, String nomMod, String semestre) {
		this.idMod = idMod;
		this.nomMod = nomMod;
		this.semestre = semestre;
		this.evalOk = 0;
	}
	
	public Module(int idMod, String nomMod, String semestre, int evalOk) {
		this.idMod = idMod;
		this.nomMod = nomMod;
		this.semestre = semestre;
		this.evalOk = evalOk;
	}
	
	// getters/setters
	public int getIdMod() {return this.idMod;}
	public String getNomMod() {return this.nomMod;}
	public String getSemestre() {return this.semestre;}
	public int getEvalOk() {return this.evalOk;}
	public int getNbEtudiants() { return nbEtudiants; }
    public double getMoyenne() { return moyenne; }
    public double getSatisfaction() { return satisfaction; }

	public void setIdMod(int id) {this.idMod = id;}
	public void setNomMod(String nomMod) {this.nomMod = nomMod;}
	public void setSemestre(String sem) {this.semestre = sem;}
	public void setEvalOk(int evalOk) { this.evalOk = evalOk; }
    public void setNbEtudiants(int nbEtudiants) { this.nbEtudiants = nbEtudiants; }
    public void setMoyenne(double moyenne) { this.moyenne = moyenne; }
    public void setSatisfaction(double satisfaction) { this.satisfaction = satisfaction; }
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "INSERT INTO Module(nomMod, semestre, evalOk) VALUES(?, ?, ?);";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, this.nomMod);
			ps.setString(2, this.semestre);
			ps.setInt(3, this.evalOk);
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
		Connection connexion = DbConnect.getConnection();
		String sql = "UPDATE Module SET nomMod=?, semestre=?, evalOk=? WHERE idMod=?;";

		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, this.nomMod);
			ps.setString(2, this.semestre);
			ps.setInt(3, this.evalOk);
			ps.setInt(4, this.idMod);
			ps.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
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
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Module WHERE idMod=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			
			if (rs.next()) {
				return new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre"), rs.getInt("evalOk"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	static public ArrayList<Module> toutTrouver() {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT idMod, nomMod, semestre, evalOk, COUNT(idUser) as nbEtu, " 
				+ "AVG(valeur) as moyMod FROM Module LEFT JOIN Note USING(idMod) "
				+ "GROUP BY idMod";
		
		// cree statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			while (rs.next()) {
				Module mod = new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre"));
				mod.setNbEtudiants(rs.getInt("nbEtu"));
				mod.setMoyenne(rs.getDouble("moyMod"));
				mod.setEvalOk(rs.getInt("evalOk"));
				listeMod.add(mod);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeMod;
	}
	
	static public ArrayList<Module> listerParSpe(int idSpe) {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Module JOIN SpeMod USING(idMod) WHERE idSpe=?";
		
		// cree statement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
	        ps.setInt(1, idSpe);
	        ResultSet rs = ps.executeQuery();
	        
	        while (rs.next()) {
	            Module m = new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre"));
	            m.setEvalOk(rs.getInt("evalOk"));
	            listeMod.add(m);
	        }
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeMod;
	}
	

	static public int compterMod() {		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Module";
		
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

	public static ArrayList<Module> listerParSemestreMod(String semestre, String idMod) {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Module WHERE 1=1";
		
		// requete selon le semestre et le module sélectionné
		if (semestre != null && !semestre.equals("Tous")) {
			sql += " AND semestre=?";
		}
		if (idMod != null && !idMod.equals("Tous")) {
	        sql += " AND idMod=?";
	    }
		
		// trie selon spe, semestre et mod
		sql += " ORDER BY semestre, idMod";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            int index = 1;
            if (semestre != null && !semestre.equals("Tous")) {
            	ps.setString(index++, semestre);
            }
            if (idMod != null && !idMod.equals("Tous")) {
	            ps.setInt(index++, Integer.parseInt(idMod));
    	    }
            
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
            	Module mod = new Module();
                mod.setIdMod(rs.getInt("idMod"));
                mod.setNomMod(rs.getString("nomMod"));
                mod.setSemestre(rs.getString("semestre"));
                mod.setEvalOk(rs.getInt("evalOk"));
                listeMod.add(mod);
            }
        } catch (SQLException e) { 
        	e.printStackTrace(); 
        }
        return listeMod;
	}
	
	public static void setTousStatus(int nouvelEtat) {
	    Connection connexion = DbConnect.getConnection();
	    String sql = "UPDATE Module SET evalOk=?;";
	    
	    try (PreparedStatement ps = connexion.prepareStatement(sql)) {
	        ps.setInt(1, nouvelEtat);
	        ps.executeUpdate();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

	static public ArrayList<Module> listerOuvertsParSpe(int idSpe) {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT idMod, nomMod, semestre, evalOk, COUNT(idUser) as nbEtu, " 
				+ "AVG(valeur) as moyMod FROM Module JOIN SpeMod USING(idMod) LEFT JOIN Note USING(idMod) "
				+ "WHERE evalOk=1 AND idSpe=? GROUP BY idMod";
		
		// cree statement, modifie les parametres et exécute la requete
		try (PreparedStatement ps = connexion.prepareStatement(sql)) {
	        ps.setInt(1, idSpe);
	        ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				Module mod = new Module(rs.getInt("idMod"), rs.getString("nomMod"), rs.getString("semestre"));
				mod.setNbEtudiants(rs.getInt("nbEtu"));
				mod.setMoyenne(rs.getDouble("moyMod"));
				mod.setEvalOk(rs.getInt("evalOk"));
				listeMod.add(mod);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeMod;
	}
}
