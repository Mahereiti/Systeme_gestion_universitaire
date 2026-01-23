package javabeans;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import backend.DbConnect;

public class SpeMod {
    private int idSpe;
    private int idMod;
    
    public SpeMod() {}

    public SpeMod(int idSpe, int idMod) {
        this.idSpe = idSpe;
        this.idMod = idMod;
    }
    
    // getters/setters
    public int getIdSpe() {return this.idMod;}
    public int getIdMod() {return this.idMod;}
    
    public void setIdSpe(int id) {this.idMod = id;}
    public void setIdMod(int id) {this.idMod = id;}

    public void insert() {
        Connection connexion = DbConnect.getConnection();
        String sql = "INSERT OR IGNORE INTO Specialite_Module (idMod, idSpe) VALUES (?, ?)";
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, this.idMod);
            ps.setInt(2, this.idSpe);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public void delete() {
        Connection connexion = DbConnect.getConnection();
        String sql = "DELETE FROM Specialite_Module WHERE idMod = ? AND idSpe = ?";
        try (PreparedStatement ps = connexion.prepareStatement(sql)) {
            ps.setInt(1, this.idMod);
            ps.setInt(2, this.idSpe);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}