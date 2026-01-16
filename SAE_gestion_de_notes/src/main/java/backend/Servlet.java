package backend;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;

/**
 * Servlet implementation class Servlet
 */
@WebServlet("/Servlet")
public class Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	static ArrayList<ArrayList<String>> admins = new ArrayList<ArrayList<String>>();
	static ArrayList<ArrayList<String>> etudiants = new ArrayList<ArrayList<String>>();
	static ArrayList<ArrayList<String>> enseignants = new ArrayList<ArrayList<String>>();
	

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
			admins.add(new ArrayList<String>(Arrays.asList("admin1", "admin1")));
			etudiants.add(new ArrayList<String>(Arrays.asList("etu1", "etu1")));
			enseignants.add(new ArrayList<String>(Arrays.asList("enseignant1", "enseignant1")));
		}
		
		ArrayList<String> user = new ArrayList<String>(Arrays.asList(request.getParameter("login"), request.getParameter("password")));
		
		// Redirige l'utilisateur selon son rôle et s'il est inscrit
		if (admins.contains(user)) {
			response.sendRedirect("page_admin.html");
		} else if (etudiants.contains(user)) {
			response.sendRedirect("page_etudiant.html");
		} else if (enseignants.contains(user)) {
			response.sendRedirect("page_enseignant.html");
		} else {
			response.getWriter().println("<html><body><h1>Erreur de connexion</h1></body></html>");
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
