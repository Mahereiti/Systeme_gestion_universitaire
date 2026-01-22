package backend;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import javabeans.*;
import javabeans.Module;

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
			// recupere la session et enregistre l'utilisateur
			HttpSession session = request.getSession();
			session.setAttribute("user", user);
			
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
		HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect("login.jsp");
    	}
    	
    	Admin user = (Admin) session.getAttribute("user");
		
		// redirige l'admin vers ses différentes pages (selon l'action réalisée)
	    if (info == null || info.equals("/")) {
	    	request.setAttribute("nbEtu", Etudiant.compterEtudiants());
	    	request.setAttribute("nbEns", Enseignant.compterEnseignants());
	    	request.setAttribute("nbMod", Module.compterMod());
	    	request.setAttribute("nbNotes", Note.compterNotes());
	    	request.setAttribute("listeStats", Admin.getStatsDashboard());
	        request.getRequestDispatcher("/page_admin_dashboard.jsp").forward(request, response);
	    } else {
	        switch (info) {
            case "/inscrire_etudiant":
                request.getRequestDispatcher("/page_admin_inscrire_etudiant.jsp").forward(request, response);
                break;
            case "/saisir_note":
                request.getRequestDispatcher("/page_admin_saisir_note.jsp").forward(request, response);
                break;
            case "/liste_etudiants":
            	request.setAttribute("listeEtu", Etudiant.listerEtudiants());
                request.getRequestDispatcher("/page_admin_liste_etudiants.jsp").forward(request, response);
            	break;
            case "/modules":
                request.getRequestDispatcher("/page_admin_modules.jsp").forward(request, response);
                break;
            case "/statistiques":
                request.getRequestDispatcher("/page_admin_statistiques.jsp").forward(request, response);
                break;
            case "/logout":
                response.sendRedirect("logout.jsp");
                break;
	        }
	    }
	}

    private void gestionEnseignant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
    	HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect("login.jsp");
    	}
    	
    	Enseignant user = (Enseignant) session.getAttribute("user");
    	
    	// redirige l'enseignant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
        	int idModEval;
        	if (request.getParameter("idModEval")==null) idModEval = 0;
        	else idModEval = Integer.parseInt(request.getParameter("idModEval"));
        	request.setAttribute("statsMod", Evaluation.calculerStats(user.getIdUser(), idModEval));
        	request.setAttribute("commentaires", Evaluation.getCommentaires(user.getIdUser(), idModEval));
        	request.setAttribute("mesModules", Enseigner.trouverMesModules(user.getIdUser()));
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
                response.sendRedirect("logout.jsp");
                break;
            }
        }
    }

    private void gestionEtudiant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
    	HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect("login.jsp");
    	}
    	
    	Etudiant user = (Etudiant) session.getAttribute("user");
    	
		// redirige l'étudiant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
        	request.setAttribute("moyenne", Note.calculerMoyenne(user.getIdUser()));
        	request.setAttribute("classement", Etudiant.getClassement(user.getIdUser(), user.getIdSpe()));
        	request.setAttribute("nbModValides", Note.nbModulesValides(user.getIdUser()));
        	request.setAttribute("nbModSuivis", Note.nbModulesSuivis(user.getIdUser()));
        	request.setAttribute("listeNotes", Note.listeNotes(user.getIdUser(), request.getParameter("semestre")));
            request.getRequestDispatcher("/page_etudiant_dashboard.jsp").forward(request, response);
        } else {
            switch (info) {
            case "/mes_notes":
            	request.setAttribute("listeNotes", Note.listeNotes(user.getIdUser(), request.getParameter("semestre")));
                request.getRequestDispatcher("/page_etudiant_notes.jsp").forward(request, response);
                break;
            case "/evaluer_module":
                request.getRequestDispatcher("/page_etudiant_evaluer.jsp").forward(request, response);
                break;
            case "/logout":
            	session.invalidate();	//detruit session
                response.sendRedirect("logout.jsp");
                break;
            }
        }
    }
	
}
