package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import backend.DbConnect;

public class Etudiant extends Utilisateur {
	private String ine;
	private int idSpe;
	
	private Specialite spe;
	
	// constructeurs
	public Etudiant() {
		super();
		setRole("etudiant");
	}
	
	public Etudiant(String nom, String prenom, String username, String password, String ine, int idSpe) {
		super(); // Initialise le rôle à "etudiant"
	    this.setNom(nom);
	    this.setPrenom(prenom);
	    this.setUsername(username);
	    this.setPassword(password);
	    this.ine = ine;
	    this.idSpe = idSpe;
		this.ine = ine;
		this.idSpe = idSpe;
	}
	
	//getters / setters
	public String getIne() {return this.ine;}
	public int getIdSpe() {return this.idSpe;}
	public Specialite getSpe() {return this.spe;}
	
	public void setIne(String ine) {this.ine = ine;}
	public void setIdSpe(int id) {this.idSpe = id;}
	public void setSpe(Specialite spe) {this.spe = spe;}

	// operations CRUD : active record
	public void insert() {
		super.insert();	// insere dans la table Utilisateur et genere idUser
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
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
		Connection connexion = DbConnect.getConnection();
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
		Connection connexion = DbConnect.getConnection();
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
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur JOIN Etudiant USING(idUser)"
				+ "JOIN Specialite USING(idSpe) WHERE idUser=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			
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
                etu.setSpe(new Specialite(rs.getInt("idSpe"), rs.getString("nomSpe"), rs.getString("annee")));
                return etu;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	static public Etudiant trouverParIne(String ine) {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur JOIN Etudiant USING(idUser) JOIN Specialite USING(idSpe) WHERE ine=?";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setString(1, ine);
			ResultSet rs = ps.executeQuery();
			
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
                etu.setSpe(new Specialite(rs.getInt("idSpe"), rs.getString("nomSpe"), rs.getString("annee")));
                return etu;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	static public ArrayList<Etudiant> listerEtudiants() {
		ArrayList<Etudiant> listeEtu = new ArrayList<Etudiant>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur JOIN Etudiant USING(idUser)"
				+ "JOIN Specialite USING(idSpe)";
		
		// cree Statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
			ResultSet rs = st.executeQuery(sql);
			
			// on cree un Etudiant
			while (rs.next()) {
				Etudiant etu = new Etudiant();
				etu.setIdUser(rs.getInt("idUser"));
                etu.setNom(rs.getString("nom"));
                etu.setPrenom(rs.getString("prenom"));
                etu.setUsername(rs.getString("username"));
                etu.setPassword(rs.getString("password"));
                etu.setIne(rs.getString("ine"));
                etu.setIdSpe(rs.getInt("idSpe"));
                etu.setSpe(new Specialite(rs.getInt("idSpe"), rs.getString("nomSpe"), rs.getString("annee")));
                listeEtu.add(etu);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeEtu;
	}
	
	static public ArrayList<Etudiant> listerParSpe(int idSpe) {
		ArrayList<Etudiant> listeEtu = new ArrayList<Etudiant>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT * FROM Utilisateur JOIN Etudiant USING(idUser) JOIN Specialite USING(idSpe)";
		
		if (idSpe>0) {
			sql += "WHERE idSpe=?";
		}
		
		// cree Statement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
        	if (idSpe>0) {
                ps.setInt(1, idSpe);
    		}
            ResultSet rs = ps.executeQuery();
			
			// on cree un Etudiant
			while (rs.next()) {
				Etudiant etu = new Etudiant();
				etu.setIdUser(rs.getInt("idUser"));
                etu.setNom(rs.getString("nom"));
                etu.setPrenom(rs.getString("prenom"));
                etu.setUsername(rs.getString("username"));
                etu.setPassword(rs.getString("password"));
                etu.setIne(rs.getString("ine"));
                etu.setIdSpe(rs.getInt("idSpe"));
                etu.setSpe(new Specialite(rs.getInt("idSpe"), rs.getString("nomSpe"), rs.getString("annee")));
                listeEtu.add(etu);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeEtu;
	}
	
	static public int compterEtudiants() {		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT COUNT(*) AS total FROM Etudiant";
		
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
	
	static public String getClassement(int idUser, int idSpe) {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sqlRang = "SELECT COUNT(*)+1 AS rang FROM (SELECT AVG(valeur) as moy FROM Note "
				+ "JOIN Etudiant USING(idUser) WHERE idSpe=? GROUP BY idUser) "	//filtre par spe et par etudiant
				+ "WHERE moy > (SELECT AVG(valeur) FROM Note WHERE idUser=?)";
		
		String sqlTotal = "SELECT COUNT(*) AS total FROM Etudiant WHERE idSpe=?";
		
		int rang = 1;
		int total = 1;
		
		// cree Preparedstatement, modifie les parametres et exécute les requetes
        try {
        	PreparedStatement psRang = connexion.prepareStatement(sqlRang);
			psRang.setInt(1, idSpe);
			psRang.setInt(2, idUser);
			ResultSet rsRang = psRang.executeQuery();
			
			PreparedStatement psTot = connexion.prepareStatement(sqlTotal);
			psTot.setInt(1, idSpe);
			ResultSet rsTotal = psTot.executeQuery();
			
			if (rsRang.next()) rang = rsRang.getInt("rang");
			if (rsTotal.next()) total = rsTotal.getInt("total");
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return rang+"/"+total;
	}
}
