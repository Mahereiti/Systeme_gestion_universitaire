<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Importer bibliotheques -->
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Admin" %>
<%@ page import="javabeans.Specialite" %>


<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscrire un étudiant - UPHF</title>
    <style>
    	* {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
    	body {
            font-family: 'Inter', -apple-system, system-ui, sans-serif;
            background: #fafafa;
            display: flex;
            min-height: 100vh;
        }
        
		/* SIDEBAR */
        .sidebar {
            width: 260px;
            background: #ffffff;
            border-right: 1px solid #e5e7eb;
            padding: 20px 0;
            position: fixed;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .sidebar-header {
            padding: 0 20px 20px;
            border-bottom: 1px solid #f3f4f6;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo-icon {
            width: 36px;
            height: 36px;
            background: #0ea5e9;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 700;
            font-size: 18px;
        }

        .logo-text {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
        }

        .nav-section {
            flex: 1;
            padding: 20px 12px;
        }

        .nav-label {
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #9ca3af;
            margin: 16px 12px 8px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 12px;
            margin-bottom: 2px;
            border-radius: 6px;
            color: #6b7280;
            text-decoration: none;
            transition: all 0.15s;
            font-size: 14px;
            font-weight: 500;
        }

        .nav-item:hover {
            background: #f9fafb;
            color: #111827;
        }

        .nav-item.active {
            background: #eff6ff;
            color: #0ea5e9;
        }

        .nav-icon {
            width: 20px;
            text-align: center;
        }

        .sidebar-footer {
            padding: 16px 20px;
            border-top: 1px solid #f3f4f6;
        }

        .user-card {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            background: #e5e7eb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            color: #6b7280;
            font-size: 14px;
        }

        .user-info h4 {
            font-size: 13px;
            font-weight: 600;
            color: #111827;
        }

        .user-info p {
            font-size: 12px;
            color: #9ca3af;
        }
        
        .alert {
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 24px;
            font-size: 14px;
        }

        .alert-success {
            background: #dcfce7;
            color: #16a34a;
            border: 1px solid #86efac;
        }

        .alert-error {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }
        
        .main-content { margin-left: 260px; padding: 24px; flex: 1; }
        .form-card { background: white; border: 1px solid #e5e7eb; border-radius: 8px; padding: 32px; max-width: 700px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 6px; font-size: 14px; font-weight: 500; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #d1d5db; border-radius: 6px; }
        .btn-primary { background: #0ea5e9; color: white; border: none; padding: 10px 20px; border-radius: 6px; cursor: pointer; }
    </style>
</head>
<body>
<!-- Recupere utilisateur (javabean) -->
<%Admin u = (Admin) session.getAttribute("user");%>
<div class="sidebar">
	    <div class="sidebar-header">
	        <div class="logo">
	            <div class="logo-icon">U</div>
	            <span class="logo-text">UPHF</span>
	        </div>
	    </div>
	
	    <div class="nav-section">
	        <div class="nav-label">Principal</div>
	        <a href="${pageContext.request.contextPath}/admin" class="nav-item">
	            Dashboard
	        </a>
	
	        <div class="nav-label">Gestion</div>
	        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item active">
	            Inscrire un étudiant
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item">
	            Saisir une note
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/liste_etudiants" class="nav-item">
	            Liste étudiants
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/liste_notes" class="nav-item">
	            Liste des notes
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/gestion_evaluation" class="nav-item">
	            Gestion des évaluations
	        </a>
            <a href="${pageContext.request.contextPath}/admin/aide" class="nav-item">
                <span style="margin-right: 8px;">❓</span> Aide
            </a>
	        <div class="nav-label">Paramètres</div>
	        <a href="${pageContext.request.contextPath}/admin/logout" class="nav-item">
	            Déconnexion
	        </a>
	    </div>
	
	    <div class="sidebar-footer">
	        <div class="user-card">
	            <div class="user-avatar">AD</div>
	            <div class="user-info">
	                <h4><%= u.getPrenom()+" "+u.getNom()%></h4>
	                <p>Administrateur</p>
	            </div>
	        </div>
	    </div>
	</div>
<div class="main-content">
    <h1>Inscrire un étudiant</h1>
    
    <div class="form-card">
    	<!-- Affichage succes ou erreur saisie note -->
		<% if (request.getAttribute("msgSucces") != null) { %>
		    <div class="alert alert-success"><%= request.getAttribute("msgSucces") %></div>
		<% } %>
		<% if (request.getAttribute("msgErreur") != null) { %>
		    <div class="alert alert-error"><%= request.getAttribute("msgErreur") %></div>
		<% } %>
		
        <form action="${pageContext.request.contextPath}/admin/inscrire_etudiant" method="POST">
            
            <div class="form-group">
                <label>Nom *</label>
                <input type="text" name="nom" required>
            </div>

            <div class="form-group">
                <label>Prénom *</label>
                <input type="text" name="prenom" required>
            </div>

            <div class="form-group">
                <label>Spécialité *</label>
                <select name="idSpe" required>
                    <option value="" disabled selected>-- Choisir une spécialité --</option>
                    <% 
                        // On utilise ArrayList car c'est ce que renvoie Specialite.lister()
                        ArrayList<Specialite> liste = (ArrayList<Specialite>) request.getAttribute("listeSpe");
                        if (liste != null) {
                            for (Specialite s : liste) { 
                    %>
                        <option value="<%= s.getIdSpe() %>">
                            <%= s.getNom() %> (<%= s.getAnnee() %>)
                        </option>
                    <% 
                            }
                        } 
                    %>
                </select>
            </div>
            
            <div class="form-group">
			    <label for="ine">Numéro INE *</label>
			    <input type="text" name="ine" id="ine" class="form-control" 
			           placeholder="Ex: 123456789XR" 
			           pattern="[A-Za-z0-9]{11}" title="L'INE doit contenir 11 caractères" 
			           required>
			</div>

            <button type="submit" class="btn-primary">Inscrire l'étudiant</button>
        </form>
    </div>
</div>

</body>
</html>