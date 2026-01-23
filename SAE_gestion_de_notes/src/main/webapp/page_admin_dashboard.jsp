<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- Importer bibliotheques -->
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Administration</title>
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

        /* MAIN CONTENT */
        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 24px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
        }

        .header-actions {
            display: flex;
            gap: 12px;
        }

        .btn {
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.15s;
            border: none;
        }

        .btn-primary {
            background: #0ea5e9;
            color: white;
        }

        .btn-primary:hover {
            background: #0284c7;
        }

        /* STATS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            transition: all 0.2s;
        }

        .stat-card:hover {
            border-color: #d1d5db;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
        }

        .stat-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
        }

        .stat-badge {
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            background: #dcfce7;
            color: #16a34a;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #111827;
        }

        /* ACTIONS */
        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 16px;
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }

        .action-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            text-decoration: none;
            transition: all 0.2s;
            display: block;
        }

        .action-card:hover {
            border-color: #0ea5e9;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.1);
        }

        .action-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }

        .action-icon {
            width: 40px;
            height: 40px;
            background: #eff6ff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .action-title {
            font-size: 15px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 4px;
        }

        .action-desc {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.5;
        }

        /* TABLE */
        .table-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
        }

        .table-header {
            padding: 16px 20px;
            border-bottom: 1px solid #f3f4f6;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 15px;
            font-weight: 600;
            color: #111827;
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

/* TABLE CARD & HEADER */
.table-card {
    background: white;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    overflow: hidden;
    margin-top: 20px;
}

.table-header {
    display: flex;
    justify-content: space-between;
    padding: 12px 20px;
    background: #f9fafb;
    font-size: 12px;
    font-weight: 600;
    color: #6b7280;
    text-transform: uppercase;
    border-bottom: 1px solid #e5e7eb;
}

/* ACCORDION LOGIC */
.spe-group {
    border-bottom: 1px solid #f3f4f6;
}

.row-spe {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 14px 20px;
    background: #f8fafc;
    color: #0ea5e9;
    font-weight: 700;
    cursor: pointer;
    list-style: none; /* Cache la flèche native */
}

.row-spe::-webkit-details-marker { display: none; } /* Safari */

.row-spe:hover { background: #f1f5f9; }

/* DATA ROWS */
.row-data {
    display: flex;
    justify-content: space-between;
    padding: 12px 20px 12px 50px; /* Décalage pour hiérarchie */
    border-top: 1px solid #f3f4f6;
    font-size: 14px;
    color: #374151;
}

.col-nb {
    font-weight: 600;
    color: #111827;
}

/* PETITE ANIMATION CHEVRON */
.chevron {
    font-size: 10px;
    transition: transform 0.2s;
    color: #9ca3af;
}

.spe-group[open] .chevron {
    transform: rotate(180deg);
}

.no-data {
    padding: 30px;
    text-align: center;
    color: #9ca3af;
    font-style: italic;
}

        .badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .badge.active {
            background: #dcfce7;
            color: #16a34a;
        }

        @media (max-width: 1200px) {
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .actions-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .stats-grid,
            .actions-grid {
                grid-template-columns: 1fr;
            }
        }
        
        /* Style pour que le summary se comporte comme une ligne de tableau */
		summary {
		    display: flex;
		    justify-content: space-between; /* Pousse le nom à gauche et le nombre à droite */
		    padding: 10px;
		    border-bottom: 1px solid #eee;
		    cursor: pointer;
		    list-style: none; /* Enlève la petite flèche par défaut si tu veux mettre la tienne */
		}
		
		.table-header {
		    display: flex;
		    justify-content: space-between;
		    font-weight: bold;
		    background-color: #f8f9fa;
		    padding: 10px;
		    border-bottom: 2px solid #ddd;
		}
		
		.module-item {
		    display: flex;
		    justify-content: space-between;
		    padding: 8px 10px 8px 50px; /* Décalage vers la droite pour l'effet hiérarchique */
		    background-color: #fafafa;
		    border-bottom: 1px solid #eee;
		}
		
		.year-group summary {
		    padding-left: 30px; /* Décalage pour l'année */
		    background-color: #fcfcfc;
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
	        <a href="${pageContext.request.contextPath}/admin" class="nav-item active">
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
    <div class="evaluations-section">
        <%
            // Récupérer le module sélectionné pour les stats
            String idParam = request.getParameter("idModEval");
            int idSelected = (idParam != null) ? Integer.parseInt(idParam) : (mesModules.size() > 0 ? mesModules.get(0).getIdMod() : 0);
        %>

        <div class="section-header">
            <h2 class="section-title">Évaluations des étudiants</h2>
            <form method="get" action="">
                <select name="idModEval" class="filter-select" onchange="this.form.submit()">
                    <option value="0" ${param.semestre == '0' ? 'selected' : ''}>Tous les modules</option>
                    <% for(Module m : mesModules) { %>
                    <option value="<%=m.getIdMod()%>" ${param.idMod == m.getIdMod() ? 'selected' : ''}><%= m.getNomMod() %></option>
                    <% } %>
                </select>
            </form>
        </div>

        <!-- Recupérer stats du module sélectionné -->
        <%ArrayList<Double> statsMod = (ArrayList<Double>) request.getAttribute("statsMod");%>
        <div class="eval-grid">
            <div class="eval-item">
                <div class="eval-label">Qualité des supports</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: <%=statsMod.get(0)*20%>%"><%=statsMod.get(0) %>/5</div>
                </div>
            </div>

            <div class="eval-item">
                <div class="eval-label">Qualité pédagogique</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: <%=statsMod.get(1)*20%>%"><%=statsMod.get(1) %>/5</div>
                </div>
            </div>

            <div class="eval-item">
                <div class="eval-label">Temps de travail requis</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: <%=statsMod.get(2)*20%>%"><%=statsMod.get(2) %>/5</div>
                </div>
            </div>
        </div>

        <div class="comments-section">
            <h3 class="section-title" style="margin-bottom: 16px;">Commentaires</h3>

            <!-- Recupérer stats du module sélectionné -->
            <%ArrayList<String> commentaires = (ArrayList<String>) request.getAttribute("commentaires");%>
            <% for(String com : commentaires) { %>
            <div class="comment-card">
                <div class="comment-text"><%= com %></div>
            </div>
            <% } %>
        </div>
    </div>
	<div class="main-content">
	    <div class="header">
	        <div>
	            <h1>Dashboard</h1>
	        </div>
	        
	    </div>
	
	    <div class="stats-grid">
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Étudiants</span>
	            </div>
	            <div class="stat-value"><%=request.getAttribute("nbEtu") %></div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Enseignants</span>
	            </div>
	            <div class="stat-value"><%=request.getAttribute("nbEns") %></div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Modules</span>
	            </div>
	            <div class="stat-value"><%=request.getAttribute("nbMod") %></div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Notes saisies</span>
	            </div>
	            <div class="stat-value"><%=request.getAttribute("nbNotes") %></div>
	        </div>
	    </div>
	
	    <h2 class="section-title">Actions rapides</h2>
	    <div class="actions-grid">
	        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð¤</div>
	            </div>
	            <div class="action-title">Inscrire un étudiant</div>
	            <p class="action-desc">Créer un nouveau profil étudiant et l'assigner à une spécialité</p>
	        </a>
	
	        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð</div>
	            </div>
	            <div class="action-title">Saisir une note</div>
	            <p class="action-desc">Enregistrer les résultats d'un étudiant pour un module</p>
	        </a>
	
	        <a href="${pageContext.request.contextPath}/admin/liste_etudiants" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð</div>
	            </div>
	            <div class="action-title">Liste des étudiants</div>
	            <p class="action-desc">Consulter et gérer tous les étudiants inscrits</p>
	        </a>
	    </div>
		
		
		<!-- Recupere utilisateur (javabean) -->
		<%
		List<Map<String, Object>> listeStats = (List<Map<String, Object>>) request.getAttribute("listeStats");
		%>
		
		<div class="table-card">
		    <div class="table-header">
		        <span>Spécialité / Année</span>
		        <span>Nombre d'étudiants</span>
		    </div>
		
		    <% 
		    if (listeStats == null || listeStats.isEmpty()) { 
		    %>
		        <div class="no-data">Aucune donnée disponible</div>
		    <% 
		    } else {
		        String derniereSpe = "";
		        boolean first = true;
		        for (Map<String, Object> stat : listeStats) {
		            String spe = (String) stat.get("nomSpe");
		            
		            if (!spe.equals(derniereSpe)) {
		                if (!first) { out.print("</div></details>"); } // Ferme le précédent
		                first = false;
		    %>
		                <details class="spe-group" open>
		                    <summary class="row-spe">
		                        <span><%= spe %></span>
		                        <span class="chevron">▼</span>
		                    </summary>
		                    <div class="spe-content">
		    <% 
		                derniereSpe = spe;
		            } 
		    %>
		                <div class="row-data">
		                    <span class="col-annee">Année <%= stat.get("annee") %></span>
		                    <span class="col-nb"><%= stat.get("nbEtu") %> étudiants</span>
		                </div>
		    <% 
		        }
		        out.print("</div></details>"); // Ferme le dernier
		    } 
		    %>
		</div>
		
		
	</div>
	</body>
</html>