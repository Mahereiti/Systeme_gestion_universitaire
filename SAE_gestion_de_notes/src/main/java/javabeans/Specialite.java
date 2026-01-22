package javabeans;

import java.sql.*;
import java.util.ArrayList;

import backend.DbConnect;

public class Specialite {
    private int idSpe;
    private String nom;
    private String annee;

    // constructeurs
    public Specialite() {}

    public Specialite(int idSpe, String nom, String annee) {
        this.idSpe = idSpe;
        this.nom = nom;
        this.annee = annee;
    }

    // getters/setters
    public int getIdSpe() {return this.idSpe;}
    public String getNom() {return this.nom;}
    public String getAnnee() {return this.annee;}

    public void setIdSpe(int id) {this.idSpe = id;}
    public void setNom(String nom) {this.nom = nom;}
    public void setAnnee(String annee) {this.annee = annee;}

    // operations CRUD : active record
    public void insert() {
        // Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        String sql = "INSERT INTO Specialite(nom) VALUES(?)";

        // cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, this.nom);
            ps.executeUpdate();

            // récupère l'id généré par MySQL
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                this.idSpe = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void update() {
        // Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        String sql = "UPDATE Specialite SET nom=? WHERE idSpe=?";

        // cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setString(1, this.nom);
            ps.setInt(2, this.idSpe);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void delete() {
        // Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        String sql = "DELETE FROM Specialite WHERE idSpe=?";

        // cree Preparedstatement, modifie les parametres et exécute la requete
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, this.idSpe);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // methodes specifiques
    static public ArrayList<Specialite> toutTrouver() {
        ArrayList<Specialite> listeSpe = new ArrayList<Specialite>();

        // Recupere connexion bdd
        Connection connexion = DbConnect.getConnection();
        String sql = "SELECT * FROM Specialite";

        // cree statement et exécute la requete
        try (Statement st = connexion.createStatement()) {
            ResultSet rs = st.executeQuery(sql);

            while (rs.next()) {
                listeSpe.add(new Specialite(rs.getInt("idSpe"), rs.getString("nom"), rs.getString("annee")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listeSpe;
    }
}
