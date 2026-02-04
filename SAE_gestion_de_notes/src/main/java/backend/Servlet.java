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
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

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
			request.getRequestDispatcher("/login.jsp").forward(request, response);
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
	    // On récupère le chemin pour savoir d'où vient la requête
	    String path = request.getServletPath();

	    if ("/connexion".equals(path)) {
	        String login = request.getParameter("login");
	        String pwd = request.getParameter("password");
	        
	        Utilisateur user = Utilisateur.seConnecter(login, pwd);
	        
	        // Redirige l'utilisateur selon son rôle et s'il est inscrit
			if (user!=null) {
				// recupere la session et enregistre l'utilisateur
				HttpSession session = request.getSession(false);
				session.setAttribute("user", user);
				
				if (user instanceof Admin) {
					response.sendRedirect("admin");
					return;
				} else if (user instanceof Enseignant) {
					response.sendRedirect("enseignant");
					return;
				} else {
					response.sendRedirect("etudiant");
					return;
				}
			} else {
				request.setAttribute("msgErreur", "Identifiants incorrects");
				request.getRequestDispatcher("/login.jsp").forward(request, response);
				return;
			}

	    } else if (path.startsWith("/admin")) {
	        String info = request.getPathInfo();
	        
	        if (info.equals("/inscrire_etudiant")) {
	        	String ine = request.getParameter("ine");
	        	// verification si l'etudiant n'est pas déjà inscrit (grâce à l'ine)
	        	if (Etudiant.trouverParIne(ine)!=null) {
	                request.setAttribute("msgErreur", "Erreur lors de l'inscription : Etudiant déjà inscrit!");
		        	gestionAdmin(request, response, info);	// reaffiche formulaire avec message
	                return;		//on n'enregistre pas l'etudiant
	        	}
	        	
	        	// Inscription de l'etudiant dans la bdd
	        	int idSpe = Integer.parseInt(request.getParameter("idSpe"));
	            String nom = request.getParameter("nom");
	            String prenom = request.getParameter("prenom");
	            String login = prenom.toLowerCase() + "." + nom.toLowerCase();
	            
	            // creation de mot de passe aléatoire à 12 caracteres
	            String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789&#()-*$@!";
	            String pwd = "";
	            for (int i=0; i<12; i++) {
	            	pwd += caracteres.charAt((int) (Math.random()*caracteres.length()));
	            }
	            
	            Etudiant newEtu = new Etudiant(nom, prenom, login, pwd, ine, idSpe);
	            newEtu.insert();
	            
	            request.setAttribute("msgSucces", "Étudiant inscrit avec succès !");
	        	gestionAdmin(request, response, info);	// reaffiche formulaire avec message
	            return;
	            
	        } else if (info.equals("/saisir_note")) {
	        	// si on valide 
	        	if ("enregistrer".equals(request.getParameter("action"))) {
	        		String selection = request.getParameter("etudiantComplet");
	        		if (selection != null && selection.contains("INE:")) {
	        			String ine = selection.substring(selection.indexOf("INE:") + 4).trim();
	        			
	        			Etudiant etu = Etudiant.trouverParIne(ine);
	        			int idMod = Integer.parseInt(request.getParameter("idMod"));
	        			double noteVal = Double.parseDouble(request.getParameter("valeur"));
	        			
	        			// verification si l'etudiant n'a pas déjà une note pour le module chosi
	        			if (etu != null && Note.trouver(etu.getIdUser(), idMod) == null) {
	        				Note n = new Note(etu.getIdUser(), idMod, noteVal);
	        				n.insert();
	        				request.setAttribute("msgSucces", "Note enregistrée pour "+etu.getNom()+" "+etu.getPrenom());
	        				request.setAttribute("idSpe", etu.getIdSpe());
	        			} else request.setAttribute("msgErreur", "Erreur : Note déjà enregistrée");
	        		}
	        		
	        	}
	        	gestionAdmin(request, response, info);	// reaffiche formulaire avec message
	        	
	        } else if (info.equals("/gestion_evaluation")) {
	        	
	        	String action = request.getParameter("action");
	        	if (action.equals("toggle")) {
	        		int idMod = Integer.parseInt(request.getParameter("idMod"));
	        		Module m = Module.trouver(idMod);
	        		
	        		if (m != null) {
	        			int nouvelEtat = (m.getEvalOk() == 0) ? 1 : 0;
	        			m.setEvalOk(nouvelEtat);
	        			
	        			m.update();
	        		}
	        	} else if (action.equals("toutOuvrir")) {
	        		Module.setTousStatus(1);
	        	} else if (action.equals("toutFermer")) {
	        		Module.setTousStatus(0);
	        	}
	        	
	            // reaffiche formulaire
	        	gestionAdmin(request, response, info);
	        	
	        }
	    } else if (path.equals("/etudiant")) {
	    	if (request.getPathInfo().equals("/evaluer")) {
	    		try {
	    	        // Récupérer les données
	    	        int idMod = Integer.parseInt(request.getParameter("idMod"));
	    	        int qSupport = Integer.parseInt(request.getParameter("qualiteSupport"));
	    	        int qEquipe = Integer.parseInt(request.getParameter("qualiteEquipe"));
	    	        int qTemps = Integer.parseInt(request.getParameter("tempsTravail"));
	    	        String commentaire = request.getParameter("commentaire");
	    	        
	    	        // Récupérer etu
	    	        Etudiant etu = (Etudiant) request.getSession(false).getAttribute("user");

	    	        // Enregistrer eval
	    	        Evaluation eval = new Evaluation(etu.getIdUser(), idMod, qSupport, qEquipe, qTemps, commentaire);
	    	        eval.insert(); 

	    	        // Rediriger avec un message de succès
                    request.setAttribute("msgSucces", "Note enregistrée pour "+etu.getNom()+" "+etu.getPrenom());
                                        
	    	    } catch (Exception e) {
                    request.setAttribute("msgErreur", "Données invalides : " + e.getMessage());
	    	        gestionEtudiant(request, response, "/evaluer_module");
	    	    }
	    	}
	    }
	}

	private void gestionAdmin(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
		HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect(request.getContextPath() + "/connexion");
            return;
    	}
    	
    	Admin user = (Admin) session.getAttribute("user");
		
		// redirige l'admin vers ses différentes pages (selon l'action réalisée)
	    if (info == null || info.equals("/")) {
	    	request.setAttribute("nbEtu", Etudiant.compterEtudiants());
	    	request.setAttribute("nbEns", Enseignant.compterEnseignants());
	    	request.setAttribute("nbMod", Module.compterMod());
	    	request.setAttribute("nbNotes", Note.compterNotes());
	    	
	    	int idModEval;
        	if (request.getParameter("idModEval")==null) idModEval = 0;
        	else idModEval = Integer.parseInt(request.getParameter("idModEval"));
        	
        	request.setAttribute("listeMod", Module.toutTrouver());
        	request.setAttribute("listeStatsMod", Evaluation.calculerStats(user.getIdUser(), idModEval));
        	request.setAttribute("listeCommentaires", Evaluation.getCommentaires(user.getIdUser(), idModEval));
        	request.setAttribute("listeStatsNbEtuSpe", Admin.getStatsDashboard());
        	
	        request.getRequestDispatcher("/page_admin_dashboard.jsp").forward(request, response);
	    } else {
	        switch (info) {
            case "/inscrire_etudiant":
            	request.setAttribute("listeSpe", Specialite.toutTrouver());
                request.getRequestDispatcher("/page_admin_inscrire_etudiant.jsp").forward(request, response);
                break;
                
            case "/saisir_note":
            	request.setAttribute("listeSpe", Specialite.toutTrouver());

                // On regarde si l'admin a déjà choisi une spécialité
                String idSpeStr = request.getParameter("idSpe");
                if (idSpeStr != null && !idSpeStr.isEmpty()) {
                    int idSpe = Integer.parseInt(idSpeStr);
                    // On charge les listes filtrées
                    request.setAttribute("listeEtu", Etudiant.listerParSpe(idSpe)); 
                    request.setAttribute("listeMod", Module.listerParSpe(idSpe));
                    request.setAttribute("idSpeChoisie", idSpe);
                }
                request.getRequestDispatcher("/page_admin_saisir_note.jsp").forward(request, response);
                break;
                
            case "/liste_etudiants":
            	request.setAttribute("listeSpe", Specialite.toutTrouver());
            	
            	String idSpeStr2 = request.getParameter("idSpe");
            	int idSpe;
                if (idSpeStr2 != null) idSpe = Integer.parseInt(idSpeStr2);
                else idSpe = 0;
                
                request.setAttribute("listeEtu", Etudiant.listerParSpe(idSpe));
                request.getRequestDispatcher("/page_admin_liste_etudiant.jsp").forward(request, response);
            	break;
            	
            case "/liste_notes":
            	
            	
            	
            	System.out.println("\n\nVérification : users en BDD");
            	try (Connection c = DbConnect.getConnection();
        		     Statement st = c.createStatement();
        		     ResultSet rs = st.executeQuery("SELECT * FROM Utilisateur")) {
        		    while(rs.next()) {
        		        System.out.println("User en table : id=" + rs.getInt(1) + " | Nom=" + rs.getString(2) + " | Prenom=" + rs.getString(3)+ " | username=" + rs.getString(4)+ " | pwd=" + rs.getString(5) + " | role=" + rs.getString(6));
        		    }
        		} catch(Exception e) { e.printStackTrace(); }
            	
            	
            	
            	System.out.println("\n\nVérification : etudiants en BDD");
            	try (Connection c = DbConnect.getConnection();
        		     Statement st = c.createStatement();
        		     ResultSet rs = st.executeQuery("SELECT * FROM Etudiant")) {
        		    while(rs.next()) {
        		        System.out.println("Etu en table : id=" + rs.getInt(1) + " | ine=" + rs.getString(2) + " | idSpe=" + rs.getInt(3));
        		    }
        		} catch(Exception e) { e.printStackTrace(); }
            	
            	
            	System.out.println("\n\nVérification : notes en BDD");
            	try (Connection c = DbConnect.getConnection();
        		     Statement st = c.createStatement();
        		     ResultSet rs = st.executeQuery("SELECT * FROM Note")) {
        		    while(rs.next()) {
        		        System.out.println("Notes en table : idMod=" + rs.getInt(1) + " | idUser=" + rs.getInt(2) + " | valeur=" + rs.getDouble(3));
        		    }
        		} catch(Exception e) { e.printStackTrace(); }
            	
            	
            	
            	System.out.println("\n\nVérification : Eval en BDD");
            	try (Connection c = DbConnect.getConnection();
        		     Statement st = c.createStatement();
        		     ResultSet rs = st.executeQuery("SELECT * FROM Evaluation")) {
        		    while(rs.next()) {
        		        System.out.println("User en table : idMod=" + rs.getInt(1) + "| idUser"+rs.getInt(2)+ "| qualiteSupp=" + rs.getInt(3) + " | qualiteEquipe=" + rs.getInt(4)+ " | tempsTravail=" + rs.getInt(5)+ " | comm=" + rs.getString(6));
        		    }
        		} catch(Exception e) { e.printStackTrace(); }
            	
            	
            	
            	
            	request.setAttribute("listeSpe", Specialite.toutTrouver());
            	request.setAttribute("listeMod", Module.toutTrouver());
            	request.setAttribute("listeNotes", Note.listerParSpeSemMod(request.getParameter("specialite"), request.getParameter("semestre"), request.getParameter("module")));
            	request.setAttribute("listeStatsNotes", Note.statsNotesParSpeSemMod(request.getParameter("specialite"), request.getParameter("semestre"), request.getParameter("module")));
                request.getRequestDispatcher("/page_admin_liste_note.jsp").forward(request, response);
                break;
                
            case "/gestion_evaluation":
            	request.setAttribute("user", user);
            	request.setAttribute("listeMod", Module.toutTrouver());
            	request.setAttribute("listeModFiltres", Module.listerParSemestreMod(request.getParameter("semestre"), request.getParameter("module")));
                request.getRequestDispatcher("/page_admin_liste_module.jsp").forward(request, response);
                break;
                
            case "/logout":
            	session.invalidate();	//detruit session
                response.sendRedirect(request.getContextPath() + "/connexion");
                break;
	        }
	    }
	}

    private void gestionEnseignant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
    	HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect(request.getContextPath() + "/connexion");
            return;
    	}
    	Enseignant user = (Enseignant) session.getAttribute("user");
    	
    	// redirige l'enseignant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
        	int idModEval;
        	if (request.getParameter("idModEval")==null) idModEval = 0;
        	else idModEval = Integer.parseInt(request.getParameter("idModEval"));
        	request.setAttribute("listeStatsMod", Evaluation.calculerStats(user.getIdUser(), idModEval));
        	request.setAttribute("listeCommentaires", Evaluation.getCommentaires(user.getIdUser(), idModEval));
        	request.setAttribute("listeMesMod", Enseigner.trouverModulesEnseignant(user.getIdUser()));
            request.getRequestDispatcher("/page_enseignant_dashboard.jsp").forward(request, response);
        
        } else {
            switch (info) {
            case "/notes_module":
            	request.setAttribute("user", user);
            	request.setAttribute("listeMesMod", Enseigner.trouverModulesEnseignant(user.getIdUser()));
            	request.setAttribute("listeNotes", Note.listerParMod(user.getIdUser(), request.getParameter("idMod")));            	
                request.getRequestDispatcher("/page_enseignant_note.jsp").forward(request, response);
                break;
                
            case "/logout":
            	session.invalidate();	//detruit session
                response.sendRedirect(request.getContextPath() + "/connexion");
                break;
            }
        }
    }

    private void gestionEtudiant(HttpServletRequest request, HttpServletResponse response, String info) throws ServletException, IOException {
    	HttpSession session = request.getSession(false);	// recupere la session existante
    	
    	// si pas de session, redirige vers login
    	if (session==null || session.getAttribute("user")==null) {
            response.sendRedirect(request.getContextPath() + "/connexion");
            return;
    	}
    	
    	Etudiant user = (Etudiant) session.getAttribute("user");
    	
		// redirige l'étudiant vers ses différentes pages (selon l'action réalisée)
        if (info == null || info.equals("/")) {
        	request.setAttribute("moyenne", Note.calculerMoyenne(user.getIdUser(), request.getParameter("semestre")));
        	request.setAttribute("nbModSuivis", Note.nbModulesSuivis(user.getIdUser(), request.getParameter("semestre")));
        	request.setAttribute("nbModValides", Note.nbModulesValides(user.getIdUser(), request.getParameter("semestre")));
        	request.setAttribute("classement", Etudiant.getClassement(user.getIdUser(), user.getIdSpe(), request.getParameter("semestre")));
        	request.setAttribute("listeNotes", Note.listerParSem(user.getIdUser(), request.getParameter("semestre")));
            request.getRequestDispatcher("/page_etudiant_dashboard.jsp").forward(request, response);
        } else {
            switch (info) {
            case "/evaluer_module":
            	request.setAttribute("listeMod", Module.listerParSpe(user.getIdSpe()));
                request.getRequestDispatcher("/page_etudiant_evaluer.jsp").forward(request, response);
                break;
                
            case "/logout":
            	session.invalidate();	//detruit session
                response.sendRedirect(request.getContextPath() + "/connexion");
                break;
            }
        }
    }
	
}
