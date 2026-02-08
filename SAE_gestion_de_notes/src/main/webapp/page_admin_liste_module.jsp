<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>UPHF Admin - Gestion des évaluations</title>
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
	            padding: 32px;
	        }
	
	        .header {
	            margin-bottom: 32px;
	        }
	
	        .header h1 {
	            font-size: 26px;
	            font-weight: 700;
	            margin-bottom: 6px;
	        }
	
	        .header p {
	            color: #64748b;
	            font-size: 14px;
	        }
	
	        .alert {
	            padding: 14px 16px;
	            border-radius: 8px;
	            margin-bottom: 24px;
	            font-size: 14px;
	            display: flex;
	            align-items: center;
	            gap: 10px;
	        }
	
	        .alert-success {
	            background: #dcfce7;
	            border: 1px solid #86efac;
	            color: #166534;
	        }
	
	        .stats-cards {
	            display: grid;
	            grid-template-columns: repeat(3, 1fr);
	            gap: 16px;
	            margin-bottom: 24px;
	        }
	
	        .stat-card {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            padding: 20px;
	            text-align: center;
	        }
	
	        .stat-card-value {
	            font-size: 32px;
	            font-weight: 700;
	            margin-bottom: 6px;
	        }
	
	        .stat-card-value.green {
	            color: #10b981;
	        }
	
	        .stat-card-value.red {
	            color: #ef4444;
	        }
	
	        .stat-card-value.blue {
	            color: #0ea5e9;
	        }
	
	        .stat-card-label {
	            font-size: 13px;
	            color: #6b7280;
	            font-weight: 500;
	        }
	
	        .filter-bar {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            padding: 20px;
	            margin-bottom: 24px;
	            display: block;
	            gap: 16px;
	        }
	
	        .filter-bar label {
	            font-weight: 600;
	            font-size: 14px;
	            white-space: nowrap;
	        }
	
	        .filter-bar select {
	            padding: 8px 12px;
	            border: 1px solid #d1d5db;
	            border-radius: 6px;
	            font-size: 14px;
	            min-width: 200px;
	        }
	        
	        .filter-grid {
	            display: grid;
	            grid-template-columns: repeat(2, 1fr);
	            gap: 16px;
	            align-items: end;
	            justify-content: space-between;
	        }
	        
	        .filter-group {
			    display: flex;
			    flex-direction: row;
			    align-items: center;
			    gap: 12px;
			}
	
	        .table-card {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            overflow: hidden;
	        }
	
	        .table-header {
	            padding: 20px;
	            border-bottom: 1px solid #f3f4f6;
	            display: flex;
	            justify-content: space-between;
	            align-items: center;
	        }
	
	        .table-title {
	            font-size: 16px;
	            font-weight: 600;
	            color: #111827;
	        }
	
	        .bulk-actions {
	            display: flex;
	            gap: 8px;
	        }
	
	        .btn {
	            padding: 8px 16px;
	            border-radius: 6px;
	            font-size: 13px;
	            font-weight: 600;
	            cursor: pointer;
	            border: none;
	            transition: all 0.2s;
	        }
	
	        .btn-success {
	            background: #10b981;
	            color: white;
	        }
	
	        .btn-success:hover {
	            background: #059669;
	        }
	
	        .btn-danger {
	            background: #ef4444;
	            color: white;
	        }
	
	        .btn-danger:hover {
	            background: #dc2626;
	        }
	
	        table {
	            width: 100%;
	            border-collapse: collapse;
	        }
	
	        th {
	            background: #f9fafb;
	            padding: 12px 20px;
	            text-align: left;
	            font-size: 12px;
	            font-weight: 600;
	            color: #6b7280;
	            text-transform: uppercase;
	            letter-spacing: 0.5px;
	        }
	
	        td {
	            padding: 16px 20px;
	            border-top: 1px solid #f3f4f6;
	            font-size: 14px;
	            color: #374151;
	        }
	
	        tbody tr:hover {
	            background: #fafafa;
	        }
	
	        .badge {
	            display: inline-flex;
	            align-items: center;
	            gap: 6px;
	            padding: 5px 12px;
	            border-radius: 6px;
	            font-size: 12px;
	            font-weight: 600;
	        }
	
	        .badge-success {
	            background: #dcfce7;
	            color: #16a34a;
	        }
	
	        .badge-danger {
	            background: #fee2e2;
	            color: #dc2626;
	        }
	
	        .badge-info {
	            background: #dbeafe;
	            color: #0284c7;
	        }
	
	        .toggle-switch {
	            position: relative;
	            display: inline-block;
	            width: 52px;
	            height: 28px;
	        }
	
	        .toggle-switch input {
	            opacity: 0;
	            width: 0;
	            height: 0;
	        }
	
	        .slider {
	            position: absolute;
	            cursor: pointer;
	            top: 0;
	            left: 0;
	            right: 0;
	            bottom: 0;
	            background-color: #cbd5e1;
	            transition: .3s;
	            border-radius: 28px;
	        }
	
	        .slider:before {
	            position: absolute;
	            content: "";
	            height: 20px;
	            width: 20px;
	            left: 4px;
	            bottom: 4px;
	            background-color: white;
	            transition: .3s;
	            border-radius: 50%;
	        }
	
	        input:checked + .slider {
	            background-color: #10b981;
	        }
	
	        input:checked + .slider:before {
	            transform: translateX(24px);
	        }
	    </style>
	</head>
	<body>
	    <%
	    Admin admin = (Admin) session.getAttribute("user");
	    if (admin == null) {
	        response.sendRedirect(request.getContextPath() + "/connexion");
	        return;
	    }
	
	    ArrayList<Module> listeMod = (ArrayList<Module>) request.getAttribute("listeMod");
	    ArrayList<Module> listeModFiltres = (ArrayList<Module>) request.getAttribute("listeModFiltres");
	    
	    int totalModules = listeMod.size();
	    int modulesOuverts = 0;
	    int modulesFermes = 0;
	
	    for (Module mod : listeMod) {
	        if (mod.getEvalOk() == 1) {
	            modulesOuverts++;
	        } else {
	            modulesFermes++;
	        }
	    }
		%>
	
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
			        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item">
			            Saisir une note
			        </a>
			        <a href="${pageContext.request.contextPath}/admin/liste_etudiants" class="nav-item">
			            Liste étudiants
			        </a>
			        <a href="${pageContext.request.contextPath}/admin/liste_notes" class="nav-item">
			            Liste des notes
			        </a>
			        <a href="${pageContext.request.contextPath}/admin/gestion_evaluation" class="nav-item active">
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
			            <div class="user-avatar"><%=admin.getPrenom().charAt(0)+""+admin.getNom().charAt(0) %></div>
			            <div class="user-info">
			                <h4><%= admin.getPrenom()+" "+admin.getNom()%></h4>
			                <p>Administrateur</p>
			            </div>
			        </div>
			    </div>
			</div>
		
		<div class="main-content">
		    <div class="header">
		        <h1>Gestion des évaluations</h1>
		        <p>Autoriser ou bloquer les évaluations pédagogiques par module</p>
		    </div>
		
		        <% if (request.getParameter("success") != null) { %>
		    <div class="alert alert-success">
		        Les autorisations d'évaluation ont été mises à jour avec succès.
		    </div>
		        <% } %>
		
		    <div class="stats-cards">
		        <div class="stat-card">
		            <div class="stat-card-value blue"><%= totalModules %></div>
		            <div class="stat-card-label">Total modules</div>
		        </div>
		        <div class="stat-card">
		            <div class="stat-card-value green"><%= modulesOuverts %></div>
		            <div class="stat-card-label">Évaluations ouvertes</div>
		        </div>
		        <div class="stat-card">
		            <div class="stat-card-value red"><%= modulesFermes %></div>
		            <div class="stat-card-label">Évaluations fermées</div>
		        </div>
		    </div>
		
		    <div class="filter-bar">
		        <form action="<%= request.getContextPath() %>/admin/gestion_evaluation" method="get">
		        	<div class="filter-grid">
		                <div class="filter-group">
		                    <label>Semestre : </label>
		                    <select name="semestre" class="filter-select" onchange="this.form.submit()">
						    	<option value="Tous" ${param.semestre == 'Tous' ? 'selected' : ''}>Tous les semestres</option>
							    <option value="S1" ${param.semestre == 'S1' ? 'selected' : ''}>Semestre 1</option>
							    <option value="S2" ${param.semestre == 'S2' ? 'selected' : ''}>Semestre 2</option>
							    <option value="S3" ${param.semestre == 'S3' ? 'selected' : ''}>Semestre 3</option>
							    <option value="S4" ${param.semestre == 'S4' ? 'selected' : ''}>Semestre 4</option>
							    <option value="S5" ${param.semestre == 'S5' ? 'selected' : ''}>Semestre 5</option>
							    <option value="S6" ${param.semestre == 'S6' ? 'selected' : ''}>Semestre 6</option>
							    <option value="S7" ${param.semestre == 'S7' ? 'selected' : ''}>Semestre 7</option>
							    <option value="S8" ${param.semestre == 'S8' ? 'selected' : ''}>Semestre 8</option>
							    <option value="S9" ${param.semestre == 'S9' ? 'selected' : ''}>Semestre 9</option>
							    <option value="S10" ${param.semestre == 'S10' ? 'selected' : ''}>Semestre 10</option>
							</select>
		                </div>
		                
		                <div class="filter-group">
		                    <label>Module : </label>
		                    <select name="module" onchange="this.form.submit()">
		                        <option value="Tous">Tous les modules</option>
		                        <% for (Module mod : listeMod) { %>
		                        <option value="<%= mod.getIdMod() %>"
		                                <%= String.valueOf(mod.getIdMod()).equals(request.getParameter("module")) ? "selected" : "" %>>
		                            <%= mod.getNomMod() %>
		                        </option>
		                        <% } %>
		                    </select>
		                </div>
		            </div>
		        </form>
		    </div>
		
		    <div class="table-card">
		        <div class="table-header">
		            <span class="table-title">Configuration des modules</span>
		            <div class="bulk-actions">
		                <form action="<%= request.getContextPath() %>/admin/gestion_evaluation" method="POST" style="display: inline;">
		                    <input type="hidden" name="action" value="toutOuvrir">
		                    <button type="submit" class="btn btn-success">Tout ouvrir</button>
		                </form>
		                <form action="<%= request.getContextPath() %>/admin/gestion_evaluation" method="POST" style="display: inline;">
		                    <input type="hidden" name="action" value="toutFermer">
		                    <button type="submit" class="btn btn-danger">Tout fermer</button>
		                </form>
		            </div>
		
		        </div>
		        <table>
		            <thead>
		            <tr>
		                <th>Nom du module</th>
		                <th>Semestre</th>
		                <th style="text-align: center;">Statut évaluation</th>
		                <th style="text-align: center;">Action</th>
		            </tr>
		            </thead>
		            <tbody>
		            <% if (listeMod.size() == 0) { %>
		            <tr>
		                <td colspan="5" style="text-align:center; padding: 40px;">Aucun module trouvé</td>
		            </tr>
		            <% } else {
		                for (Module mod : listeModFiltres) {
		                    boolean evalOk = mod.getEvalOk() == 1;
		            %>
		            <tr>
		                <td><%= mod.getNomMod() %></td>
		                <td><span class="badge badge-info"><%= mod.getSemestre() %></span></td>
		                <td style="text-align: center;">
		                    <% if (evalOk) { %>
		                    <span class="badge badge-success">Ouvert aux évaluations</span>
		                    <% } else { %>
		                    <span class="badge badge-danger">Fermé aux évaluations</span>
		                    <% } %>
		                </td>
		                <td style="text-align: center;">
		                    <form action="<%= request.getContextPath() %>/admin/gestion_evaluation" method="POST" style="display: inline;">
		                        <input type="hidden" name="idMod" value="<%= mod.getIdMod() %>">
		                        <input type="hidden" name="action" value="toggle">
		                        <label class="toggle-switch">
		                            <input type="checkbox" <%= evalOk ? "checked" : "" %> onchange="this.form.submit()">
		                            <span class="slider"></span>
		                        </label>
		                    </form>
		                </td>
		            </tr>
		            <% }
		            } %>
		            </tbody>
		        </table>
		    </div>
		</div>
	    <script>
	        if (window.location.search.includes('success=1')) {
	            setTimeout(function() {
	                let url = window.location.pathname;
	                if (window.location.search.includes('semestre=')) {
	                    url += '?semestre=' + new URLSearchParams(window.location.search).get('semestre');
	                }
	                window.history.replaceState({}, document.title, url);
	            }, 3000);
	        }
	    </script>
	</body>
</html>