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
@WebServlet("/Servlet")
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
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		String login = request.getParameter("login");
		String pwd = request.getParameter("password");
		
		Utilisateur user = Utilisateur.seConnecter(login, pwd);
		
		// Redirige l'utilisateur selon son rôle et s'il est inscrit
		if (user!=null) {
			if (user instanceof Admin) {
				response.sendRedirect("page_admin_dashbord.html");
			} else if (user instanceof Enseignant) {
				response.sendRedirect("page_enseignant_dashboard.html");
			} else response.sendRedirect("page_etudiant_dashboard.html");
		} else response.getWriter().println("<html><body><h1>Erreur de connexion</h1></body></html>");
	}

}
