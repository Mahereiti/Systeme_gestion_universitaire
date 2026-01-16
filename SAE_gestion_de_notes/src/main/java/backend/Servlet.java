package backend;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javabeans.Etudiant;
import javabeans.Users;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;

/**
 * Servlet implementation class Servlet
 */
@WebServlet("/Servlet")
public class Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	static ArrayList<Users> admins = new ArrayList<Users>();
	static ArrayList<Users> etudiants = new ArrayList<Users>();
	static ArrayList<Users> enseignants = new ArrayList<Users>();
	

    /**
     * Default constructor. 
     */
    public Servlet() {
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Comptes inscrits
		if (admins.size()==0) {
			// Inscription des comptes de base
			Users admin1 = new Users();
			admin1.setPrenom("admin");
			admin1.setNom("1");
			admin1.setPwd("admin1");
			
			Users enseignant1 = new Users();
			enseignant1.setPrenom("enseignant");
			enseignant1.setNom("1");
			enseignant1.setPwd("enseignant1");
			
			Users etu1 = new Etudiant();
			etu1.setPrenom("etu");
			etu1.setNom("1");
			etu1.setPwd("etu1");
			
			admins.add(admin1);
			etudiants.add(etu1);
			enseignants.add(enseignant1);
		}
				
		// recuperer nom, prenom selon le login de type : prenom.nom
		String nom = "";
		String prenom = "";
		String pwd = "";
		try {
			String[] login = request.getParameter("login").split("\\.");		
			prenom = login[0];
			nom = login[1];
			pwd = request.getParameter("password");
		} catch (ArrayIndexOutOfBoundsException e) {
			response.getWriter().println("<html><body><h1>Erreur de connexion</h1></body></html>");
		}
		
		
		// Redirige l'utilisateur selon son rôle et s'il est inscrit
		boolean trouveOk = false;
		for (Users u : admins) {
			if (u.getPrenom().equals(prenom)&& u.getNom().equals(nom) && u.getPwd().equals(pwd)) {
				response.sendRedirect("page_admin.html");
				trouveOk = true;
				break;
			}
		}
		if (!trouveOk) {
			for (Users u : etudiants) {
				if (u.getPrenom().equals(prenom)&& u.getNom().equals(nom) && u.getPwd().equals(pwd)) {
					response.sendRedirect("page_etudiant.html");
					trouveOk = true;
					break;
				}
			}
		}
		if (!trouveOk) {
			for (Users u : enseignants) {
				if (u.getPrenom().equals(prenom)&& u.getNom().equals(nom) && u.getPwd().equals(pwd)) {
					response.sendRedirect("page_enseignant.html");
					trouveOk = true;
					break;
				}
			}
		}
		
		if (!trouveOk) response.getWriter().println("<html><body><h1>Erreur de connexion</h1></body></html>");
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
