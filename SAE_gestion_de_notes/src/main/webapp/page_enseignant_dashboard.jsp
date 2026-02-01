<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!-- Importer bibliotheques -->
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Utilisateur" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Evaluation" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Espace Enseignant - UPHF</title>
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

        .header {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 24px;
            margin-bottom: 24px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .header p {
            font-size: 14px;
            color: #6b7280;
        }

        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .module-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            transition: all 0.2s;
            cursor: pointer;
        }

        .module-card:hover {
            border-color: #0ea5e9;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.1);
        }

        .module-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 12px;
        }

        .module-title {
            font-size: 15px;
            font-weight: 600;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .module-code {
            font-size: 12px;
            color: #6b7280;
            font-family: 'Monaco', monospace;
        }

        .module-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 600;
            background: #eff6ff;
            color: #0ea5e9;
        }

        .module-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid #f3f4f6;
        }

        .stat {
            text-align: center;
        }

        .stat-value {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
        }

        .stat-label {
            font-size: 11px;
            color: #6b7280;
            margin-top: 2px;
        }

        .evaluations-section {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 24px;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #0f172a;
        }

        .filter-select {
            padding: 6px 12px;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            font-size: 13px;
            font-family: inherit;
        }

        .eval-grid {
            display: grid;
            gap: 20px;
        }

        .eval-item {
            display: grid;
            grid-template-columns: 200px 1fr;
            gap: 16px;
            align-items: center;
        }

        .eval-label {
            font-size: 14px;
            color: #374151;
            font-weight: 500;
        }

        .progress-bar {
            height: 32px;
            background: #f3f4f6;
            border-radius: 6px;
            overflow: hidden;
            position: relative;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #0ea5e9, #06b6d4);
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding-right: 12px;
            color: white;
            font-size: 13px;
            font-weight: 600;
            transition: width 0.8s ease;
        }

        .comments-section {
            margin-top: 32px;
        }

        .comment-card {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            padding: 16px;
            margin-bottom: 12px;
        }

        .comment-text {
            font-size: 14px;
            color: #374151;
            line-height: 1.6;
            margin-bottom: 8px;
        }

        .comment-meta {
            font-size: 12px;
            color: #9ca3af;
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .modules-grid {
                grid-template-columns: 1fr;
            }

            .eval-item {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<!-- Recupere utilisateur (javabean) -->
<%Utilisateur u = (Utilisateur) session.getAttribute("user");%>
<div class="sidebar">
    <div class="logo">
        <div class="logo-icon">U</div>
        <span class="logo-text">UPHF</span>
    </div>

    <div class="nav-section">
        <a href="#" class="nav-item active">
            Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/enseignant/notes_module" class="nav-item">
            Notes
        </a>
        <a href="${pageContext.request.contextPath}/enseignant/logout" class="nav-item">
            Déconnexion
        </a>
    </div>
    
    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar"><%=u.getPrenom().charAt(0)+""+u.getNom().charAt(0) %></div>
            <div class="user-info">
                <h4><%= u.getPrenom()+" "+u.getNom()%></h4>
                <p>Enseignant</p>
            </div>
        </div>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Espace Enseignant</h1>
        <p>Prof. 
        <%= u.getPrenom()+" "+u.getNom()%></p>
    </div>

    <div class="modules-grid">
		<!-- Recupere liste de notes -->
		<%ArrayList<Module> mesModules = (ArrayList<Module>) request.getAttribute("mesModules");%>

		<%if (mesModules.size()==0) {%>
			<div class="module-card">
				<div class="module-title">Aucun module enseigné...</div>
			</div>
		<%} else { %>
		<%for (int i=0; i<mesModules.size() && i<3; i++) {%>
        <div class="module-card">
            <div class="module-header">
				<div>
					<div class="module-title"><%=mesModules.get(i).getNomMod() %></div>
					<span class="module-badge"><%=mesModules.get(i).getSemestre() %></span>
				</div>
			</div>
            <div class="module-stats">
                <div class="stat">
                    <div class="stat-value"><%=mesModules.get(i).getNbEtudiants() %></div>
                    <div class="stat-label">Étudiants</div>
                </div>
                <div class="stat">
                    <div class="stat-value"><%=mesModules.get(i).getMoyenne() %></div>
                    <div class="stat-label">Moyenne</div>
                </div>
                <div class="stat">
                    <div class="stat-value"><%=mesModules.get(i).getSatisfaction() %>/5</div>
                    <div class="stat-label">Satisfaction</div>
                </div>
            </div>
        </div>
	<%}} %>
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
				    <option value="0" ${param.idModEval == '0' ? 'selected' : ''}>Tous les modules</option>
	                <% String idModEval = request.getParameter("idModEval");
	                for(Module m : mesModules) { 
	                	String mIdEval = String.valueOf(m.getIdMod());
	                    String isSelected = mIdEval.equals(idModEval) ? "selected" : "";
	                %>
	                    <option value="<%= mIdEval %>" <%= isSelected %>>
	                        <%= m.getNomMod() %>
	                    </option>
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
			<% if (commentaires.size()==0) { %>
				<div class="comment-card">
					<div class="comment-text">Aucuns commentaires...</div>
				</div>
			<% } %>
			<% for(String com : commentaires) { %>
				<div class="comment-card">
					<div class="comment-text"><%= com %></div>
				</div>
			<% } %>
        </div>
    </div>
</div>
</body>
</html>