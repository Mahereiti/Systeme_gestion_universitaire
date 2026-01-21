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
@WebServlet({"/connexion", "/admin/*", "/enseignant/*", "/etudiant/*"})
public class Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public Servlet() {}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String path = request.getServletPath();
		String info = request.getPathInfo();	// ../??
		
		// redirection des pages
		switch (path) {
        case "/connexion":
            request.getRequestDispatcher("login.jsp").forward(request, response);
            break;
        case "/admin":
            gestionAdmin(request, response, info);
            break;
        case "/enseignant":
            gestionEnseignant(request, response, info);
            break;
        case "/etudiant":
            gestionEtudiant(request, response, info);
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
				response.sendRedirect("admin");
			} else if (user instanceof Enseignant) {
				response.sendRedirect("enseignant");
			} else response.sendRedirect("etudiant");
		} else {
			request.setAttribute("msgErreur", "Identifiants incorrects");
			request.getRequestDispatcher("login.jsp").forward(request, response);
		}
	}

	private void gestionAdmin(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
		// redirige l'admin vers ses différentes pages (selon l'action réalisée)
	    if (info == null || info.equals("/")) {
	        request.getRequestDispatcher("/page_admin_dashboard.jsp").forward(request, response);
	    } else {
	        switch (info) {
            case "/inscrire_etudiant":
                request.getRequestDispatcher("/page_admin_inscrire_etudiant.jsp").forward(request, response);
                break;
            case "/saisir_note":
                request.getRequestDispatcher("/page_admin_saisir_note.jsp").forward(request, response);
                break;
            case "/modules":
                request.getRequestDispatcher("/page_admin_modules.jsp").forward(request, response);
                break;
            case "/statistiques":
                request.getRequestDispatcher("/page_admin_statistiques.jsp").forward(request, response);
                break;
            case "/logout":
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;
	        }
	    }
	}

    private void gestionEnseignant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
		// redirige l'enseignant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
            request.getRequestDispatcher("/page_enseignant_dashboard.jsp").forward(request, response);
        } else {
            switch (info) {
            case "/notes_module":
                request.getRequestDispatcher("/page_enseignant_notes.jsp").forward(request, response);
                break;
            case "/evaluations":
                request.getRequestDispatcher("/page_enseignant_evaluations.jsp").forward(request, response);
                break;
            case "/logout":
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;
            }
        }
    }

    private void gestionEtudiant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
		// redirige l'étudiant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
            request.getRequestDispatcher("/page_etudiant_dashboard.jsp").forward(request, response);
        } else {
            switch (info) {
            case "/mes_notes":
                request.getRequestDispatcher("/page_etudiant_notes.jsp").forward(request, response);
                break;
            case "/evaluer_module":
                request.getRequestDispatcher("/page_etudiant_evaluer.jsp").forward(request, response);
                break;
            case "/logout":
                request.getRequestDispatcher("login.jsp").forward(request, response);
                break;
            }
        }
    }
	
}
