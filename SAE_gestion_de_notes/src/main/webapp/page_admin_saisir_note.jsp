<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Importer bibliotheques -->
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Specialite" %>
<%@ page import="javabeans.Etudiant" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisir une note - UPHF</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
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

        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 24px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 24px;
        }

        .form-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 32px;
            max-width: 700px;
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

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            color: #374151;
            margin-bottom: 6px;
            font-size: 14px;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }

        .btn {
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            border: none;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background: #0ea5e9;
            color: white;
        }

        .btn-primary:hover {
            background: #0284c7;
        }

        .btn-secondary {
            background: #f3f4f6;
            color: #374151;
            margin-left: 12px;
        }

        @media (max-width: 768px) {
            .sidebar { display: none; }
            .main-content { margin-left: 0; }
        }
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
	        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item">
	            Inscrire un étudiant
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item active">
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
    <div class="header">
        <h1>Saisir une note</h1>
    </div>

    <div class="form-card">
    	<!-- Affichage succes ou erreur saisie note -->
		<% if (request.getAttribute("msgSucces") != null) { %>
		    <div class="alert alert-success"><%= request.getAttribute("msgSucces") %></div>
		<% } %>
		<% if (request.getAttribute("msgErreur") != null) { %>
		    <div class="alert alert-error"><%= request.getAttribute("msgErreur") %></div>
		<% } %>
		
		<form method="GET" action="">
	        <div class="form-group">
	            <label>Choisir la Spécialité :</label>
	            <!-- Quand on change la spé, le formulaire s'envoie tout seul -->
	            <select name="idSpe" onchange="this.form.submit()">
	                <option value="">-- Sélectionner --</option>
	                <% for(Specialite s : (ArrayList<Specialite>)request.getAttribute("listeSpe")) { %>
	                    <option value="<%= s.getIdSpe() %>" 
	                        <%= (request.getAttribute("idSpeChoisie") != null && (int)request.getAttribute("idSpeChoisie") == s.getIdSpe()) ? "selected" : "" %>>
	                        <%= s.getNom()+" - "+s.getAnnee()%>
	                    </option>
	                <% } %>
	            </select>
	        </div>
	    </form>
	    
	    <!-- Le reste du formulaire ne s'affiche QUE si une spé est choisie -->
    	<% if (request.getAttribute("idSpeChoisie") != null) { %>
	        <form action="${pageContext.request.contextPath}/admin/saisir_note" method="POST">
	            <div class="form-group">
	                <label>Module *</label>
	                <select name="idMod" required>
	                    <option value="" disabled selected>Sélectionner un module...</option>
	                    <% 
			                ArrayList<Module> listeMod = (ArrayList<Module>) request.getAttribute("listeMod");
			                if (listeMod != null) {
			                    for (Module mod : listeMod) {
			            %>
					                <option value="<%= mod.getIdMod() %>">
					                    <%= mod.getNomMod() %>
					                </option>
			            <% 
			                    }
			                } 
			            %>
	                </select>
	            </div>
	            
	            <div class="form-group">
			        <label>Rechercher l'étudiant (Nom/Prénom/INE) *</label>
			        <!-- L'input où on tape le nom -->
			        <input list="listeEtu" name="etudiantComplet" id="etudiant_input" 
			               placeholder="Commencez à taper le nom..." autocomplete="off" required>
			        
			        <!-- La liste cachée qui filtre automatiquement -->
			        <datalist id="listeEtu">
			            <% 
			                ArrayList<Etudiant> etus = (ArrayList<Etudiant>) request.getAttribute("listeEtu");
			                if (etus != null) {
			                    for (Etudiant e : etus) {
			            %>
			                		<option value="<%= e.getNom() %> <%= e.getPrenom() %> - INE: <%= e.getIne() %>">
			            <% 		}
			                } 
			            %>
			        </datalist>
			    </div>
	
	            <div class="form-group">
	                <label>Note (sur 20) *</label>
	                <input type="number" name="valeur" required
	                       min="0" max="20" step="0.01" placeholder="14.5">
	            </div>
	
	            <div style="margin-top: 32px; padding-top: 24px; border-top: 1px solid #f3f4f6;">
	                <button type="submit" class="btn btn-primary">Enregistrer</button>
	                <a href="${pageContext.request.contextPath}/admin" class="btn btn-secondary">Annuler</a>
	            </div>
	        </form>
	   	<% } %>
    </div>
</div>
</body>
</html>