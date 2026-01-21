package backend;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javabeans.*;

import java.io.IOException;

/**
 * Servlet implementation class Servlet
 */
@WebServlet({"/connexion", "/admin", "/enseignant", "/etudiant"})
public class Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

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
		String path = request.getServletPath();
		String action = request.getParameter("action");
		
		switch(path) {
		case "/connexion":
			request.getRequestDispatcher("login.jsp").forward(request, response);
			break;
		case "/admin":
			// si on fait une action specifique (clic sur barre de navigation)
			if (action != null) {
				switch(action) {
				case "inscrire_etudiant":
					request.getRequestDispatcher("page_admin_inscrire_etudiant.html").forward(request, response);
					break;
				case "saisir_note":
					request.getRequestDispatcher("page_admin_saisir_note.html").forward(request, response);
					break;
				case "modules":
					request.getRequestDispatcher("page_admin_modules.html").forward(request, response);
					break;
				case "statistiques":
					request.getRequestDispatcher("page_admin_statistiques.html").forward(request, response);
					break;
				case "logout":
					request.getRequestDispatcher("logout.html").forward(request, response);
					break;
				}
			}
			break;
		case "/enseignant":
			if (action != null) {
				switch(action) {
				case "inscrire_etudiant":
					request.getRequestDispatcher("page_admin_inscrire_etudiant.html").forward(request, response);
					break;
				case "saisir_note":
					request.getRequestDispatcher("page_admin_saisir_note.html").forward(request, response);
					break;
				case "modules":
					request.getRequestDispatcher("page_admin_modules.html").forward(request, response);
					break;
				case "statistiques":
					request.getRequestDispatcher("page_admin_statistiques.html").forward(request, response);
					break;
				case "logout":
					request.getRequestDispatcher("logout.html").forward(request, response);
					break;
				}
			}
			break;
		case "/etudiant":
			break;
		}
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String login = request.getParameter("login");
		String pwd = request.getParameter("password");
		
		Utilisateur user = Utilisateur.seConnecter(login, pwd);
		
		// Redirige l'utilisateur selon son rôle et s'il est inscrit
		if (user!=null) {
			if (user instanceof Admin) {
				response.sendRedirect("page_admin_dashboard.html");
			} else if (user instanceof Enseignant) {
				response.sendRedirect("page_enseignant_dashboard.html");
			} else response.sendRedirect("page_etudiant_dashboard.html");
		} else {
			request.setAttribute("msgErreur", "Identifiants incorrects");
			request.getRequestDispatcher("login.jsp").forward(request, response);
		}
	}

}
