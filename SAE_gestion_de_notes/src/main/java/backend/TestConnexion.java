package backend;


import java.sql.Connection;

public class TestConnexion {
    public static void main(String[] args) {
        
        // On appelle ta méthode de connexion
        Connection c = MySQLConnect.getConnection();

        // Le test ultra simple
        if (c == null) {
            System.out.println("FAUX (La connexion est vide)");
        } else {
            System.out.println("CONNECTE");
        }
        
    }
}