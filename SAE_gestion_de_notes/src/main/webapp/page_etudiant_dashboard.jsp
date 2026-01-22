<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!-- Importer bibliotheques -->
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Note" %>
<%@ page import="javabeans.Etudiant" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Espace Étudiant - UPHF</title>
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

        /* MAIN CONTENT */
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

        /* MOYENNE + STATS */
        .top-grid {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 16px;
            margin-bottom: 24px;
        }

        .moyenne-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 24px;
            text-align: center;
        }

        .moyenne-value {
            font-size: 48px;
            font-weight: 700;
            color: #0ea5e9;
            margin-bottom: 8px;
        }

        .moyenne-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
        }

        .stats-grid {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 12px;
            color: #6b7280;
        }

        /* ACTIONS */
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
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
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .action-card:hover {
            border-color: #0ea5e9;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.1);
        }

        .action-icon {
            width: 48px;
            height: 48px;
            background: #eff6ff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            flex-shrink: 0;
        }

        .action-content h3 {
            font-size: 15px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 4px;
        }

        .action-content p {
            font-size: 13px;
            color: #6b7280;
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

        .filter-select {
            padding: 6px 12px;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            font-size: 13px;
            font-family: inherit;
            cursor: pointer;
            background: white;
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

        .note-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 56px;
            padding: 6px 10px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13px;
        }

        @media (max-width: 1024px) {
            .top-grid {
                grid-template-columns: 1fr;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .actions-grid {
                grid-template-columns: 1fr;
            }
        }
        
        /* Classes dynamiques pour les couleurs de notes */
        .note-excellent { background: #dcfce7; color: #16a34a; }
        .note-good { background: #dbeafe; color: #0284c7; }
        .note-average { background: #fef3c7; color: #ca8a04; }
        .note-bad { background: #fee2e2; color: #dc2626; }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>
<body>
<!-- Recupere utilisateur (javabean) -->
<%Etudiant etu = (Etudiant) session.getAttribute("user");%>
<div class="sidebar">
    <div class="sidebar-header">
        <div class="logo">
            <div class="logo-icon">U</div>
            <span class="logo-text">UPHF</span>
        </div>
    </div>

    <div class="nav-section">
        <a href="#" class="nav-item active">
            Accueil
        </a>
        <a href="${pageContext.request.contextPath}/etudiant/mes_notes" class="nav-item">
            Mes Notes
        </a>
        <a href="${pageContext.request.contextPath}/etudiant/evaluer_module" class="nav-item">
            Évaluer
        </a>
        <a href="${pageContext.request.contextPath}/etudiant/logout" class="nav-item">
            Déconnexion
        </a>
    </div>

    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar">JD</div>
            <div class="user-info">
                <h4><%= etu.getPrenom()+" "+etu.getNom()%></h4>
                <p>Étudiant - INE <%= etu.getIne()%></p>
            </div>
        </div>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Bonjour <%= etu.getPrenom()%></h1>
        <p><%=etu.getSpe().getNom()+" - "+etu.getSpe().getAnnee() %></p>
    </div>

    <div class="top-grid">
        <div class="moyenne-card">
            <div class="moyenne-value">
            	<%=request.getAttribute("moyenne")%>
            </div>
            <div class="moyenne-label">Moyenne générale</div>
        </div>

        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-value">
                	<%=request.getAttribute("nbModSuivis")%>
                </div>
                <div class="stat-label">Modules suivis</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">
                	<%=request.getAttribute("nbModValides")%>
                </div>
                <div class="stat-label">Modules validés</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">
                	<%=request.getAttribute("classement")%>
                </div>
                <div class="stat-label">Classement</div>
            </div>
        </div>
    </div>

    <div class="actions-grid">
        <a href="${pageContext.request.contextPath}/etudiant/mes_notes" class="action-card">
            <div class="action-icon">📄</div>
            <div class="action-content">
                <h3>Consulter mes notes</h3>
                <p>Voir tous vos résultats par semestre</p>
            </div>
        </a>

        <a href="${pageContext.request.contextPath}/etudiant/evaluer_module" class="action-card">
            <div class="action-icon">⭐</div>
            <div class="action-content">
                <h3>Évaluer un module</h3>
                <p>Donnez votre avis sur vos cours</p>
            </div>
        </a>
    </div>

    <div class="table-card">
        <div class="table-header">
            <h3 class="table-title">Notes</h3>
	        <form action="etudiant" method="get">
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
			</form>
        </div>
        
		<!-- Recupere liste de notes -->
		<%ArrayList<Note> listeNotes = (ArrayList<Note>) request.getAttribute("listeNotes");%>
		<table>
			<thead>
				<tr>
					<th>Semestre</th>
					<th>Module</th>
					<th>Note</th>
				</tr>
			</thead>
			<tbody>
				<%="" %>
				<%if (listeNotes.size()==0) {%>
					<td colspan="4" style="text-align:center;"><%="Aucune note disponible" %></td>
				<%} else { %>
				<%for (int i=0; i<listeNotes.size(); i++) {%>
					<tr>
						<td><%=listeNotes.get(i).getMod().getSemestre() %></td>
						<td><%=listeNotes.get(i).getMod().getNomMod() %></td>
						<td>
							<% if (listeNotes.get(i).getValeur() >= 16) { %>
		                        <span class="note-badge note-excellent"><%= listeNotes.get(i).getValeur() %></span>
		                    <% } else if (listeNotes.get(i).getValeur() >= 14) { %>
		                        <span class="note-badge note-good"><%= listeNotes.get(i).getValeur() %></span>
		                    <% } else if (listeNotes.get(i).getValeur() >= 10) { %>
		                        <span class="note-badge note-average"><%= listeNotes.get(i).getValeur() %></span>
		                    <% } else { %>
		                        <span class="note-badge note-bad"><%= listeNotes.get(i).getValeur() %></span>
		                    <% } %>
		             	</td>
					</tr>
				<%}} %>
			</tbody>
		</table>
    </div>
</div>
</body>
</html>