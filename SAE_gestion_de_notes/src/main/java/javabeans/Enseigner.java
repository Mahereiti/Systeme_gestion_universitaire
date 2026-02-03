package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import backend.DbConnect;

public class Enseigner {
	private int idUser;		// id enseignant
	private int idMod;
	
	// constructeurs
	public Enseigner() {}
	
	public Enseigner(int idUser, int idMod) {
		this.idUser = idUser;
		this.idMod = idMod;
	}
	
	// getters/setters
	public int getIdUser() {return this.idUser;}
	public int getIdMod() {return this.idMod;}
	
	public void setIdUser(int id) {this.idUser = id;}
	public void setIdMod(int id) {this.idMod = id;}
	
	// operations CRUD : active record
	public void insert() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "INSERT INTO Enseigner VALUES (?, ?)";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, this.idUser);
			ps.setInt(2, this.idMod);
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}
	
	public void delete() {
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "DELETE FROM Enseigner WHERE idUser = ? AND idMod = ?";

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
	static public ArrayList<Module> trouverModulesEnseignant(int id) {
		ArrayList<Module> listeMod = new ArrayList<Module>();
		
		// Recupere connexion bdd
		Connection connexion = DbConnect.getConnection();
		String sql = "SELECT M.*, " +
	             "(SELECT COUNT(*) FROM Etudiant WHERE idSpe=(SELECT idSpe FROM SpeMod WHERE idMod=M.idMod)) as nbEtu, " +
	             "(SELECT AVG(valeur) FROM Note WHERE idMod=M.idMod) as moy, " +
	             "(SELECT AVG(qualiteSupport) FROM Evaluation WHERE idMod=M.idMod) as satisfaction " +
	             "FROM Enseigner JOIN Module M USING(idMod) WHERE idUser=? ORDER BY M.nomMod";
		
		// cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			
			while (rs.next()) {
				Module mod = new Module();
				mod.setIdMod(rs.getInt("idMod"));
				mod.setNomMod(rs.getString("nomMod"));
				mod.setSemestre(rs.getString("semestre"));
				mod.setNbEtudiants(rs.getInt("nbEtu"));
				mod.setMoyenne(rs.getDouble("moy"));
				mod.setSatisfaction(rs.getDouble("satisfaction"));
				listeMod.add(mod);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return listeMod;
	}
}
