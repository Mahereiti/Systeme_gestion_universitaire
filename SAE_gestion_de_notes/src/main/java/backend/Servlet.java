package backend;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;

/**
 * Servlet implementation class Servlet
 */
@WebServlet("/Servlet")
public class Servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	static ArrayList<ArrayList<String>> users = new ArrayList<ArrayList<String>>();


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
		// Enregistrement user
		ArrayList<String> user = new ArrayList<>();
		user.add(request.getParameter("login"));
		user.add(request.getParameter("password"));
		user.add(request.getParameter("role"));
		users.add(user);
		
		String role = request.getParameter("role");
		if (role.equals("admin")) {
			response.sendRedirect("page_admin.html");
		} else if (role.equals("etudiant")) {
			response.sendRedirect("page_etudiant.html");
		} else if (role.equals("enseignant")) {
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
