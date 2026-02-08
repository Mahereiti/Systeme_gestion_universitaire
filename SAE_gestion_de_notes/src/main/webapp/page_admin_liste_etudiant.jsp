<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="javabeans.Etudiant" %>
<%@ page import="javabeans.Specialite" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>UPHF Admin - Liste des étudiants</title>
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
	
	        .filter-bar {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            padding: 20px;
	            margin-bottom: 24px;
	            display: flex;
	            gap: 16px;
	            align-items: center;
	        }
	
	        .filter-bar label {
	            font-weight: 600;
	            font-size: 14px;
	        }
	
	        .filter-bar select {
	            padding: 8px 12px;
	            border: 1px solid #d1d5db;
	            border-radius: 6px;
	            font-size: 14px;
	            min-width: 200px;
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
	        }
	
	        .table-title {
	            font-size: 16px;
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
	            color: #6b7280;
	            text-transform: uppercase;
	            letter-spacing: 0.5px;
				cursor: pointer;
			}
			
			th:hover {
			    background: #f1f5f9;
			}
			
	        td {
	            padding: 16px 20px;
	            font-size: 14px;
	            color: #374151;
	        }
	
	        tbody tr:hover {
	            background: #fafafa;
	        }
	
	        .badge {
	            display: inline-block;
	            padding: 4px 10px;
	            border-radius: 6px;
	            font-size: 12px;
	            font-weight: 600;
	        }
	
	        .badge-info {
	            background: #dbeafe;
	            color: #0284c7;
	        }
	
	        .count-badge {
	            background: #f1f5f9;
	            color: #475569;
	            padding: 4px 12px;
	            border-radius: 6px;
	            font-size: 13px;
	            font-weight: 600;
	            margin-left: 8px;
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
		
		    ArrayList<Etudiant> listeEtu = (ArrayList<Etudiant>) request.getAttribute("listeEtu");
		    ArrayList<Specialite> listeSpe = (ArrayList<Specialite>) request.getAttribute("listeSpe");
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
		        <a href="${pageContext.request.contextPath}/admin" class="nav-item">Dashboard</a>
		        
		        <div class="nav-label">Gestion</div>
		        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item">Inscrire un étudiant</a>
		        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item">Saisir une note</a>
		        <a href="${pageContext.request.contextPath}/admin/liste_etudiants" class="nav-item active">Liste étudiants</a>
		        <a href="${pageContext.request.contextPath}/admin/liste_notes" class="nav-item">Liste des notes</a>
		        <a href="${pageContext.request.contextPath}/admin/gestion_evaluation" class="nav-item">Gestion des évaluations</a>
                <a href="${pageContext.request.contextPath}/admin/aide" class="nav-item">
                    <span style="margin-right: 8px;">❓</span> Aide
                </a>
		        <div class="nav-label">Paramètres</div>
		        <a href="${pageContext.request.contextPath}/admin/logout" class="nav-item">Déconnexion</a>
		    </div>
		
		    <div class="sidebar-footer">
		        <div class="user-card">
		            <div class="user-avatar">AD</div>
		            <div class="user-info">
		                <h4><%= admin.getPrenom()+" "+admin.getNom()%></h4>
		                <p>Administrateur</p>
		            </div>
		        </div>
		    </div>
		</div>
		
		<div class="main-content">
		    <div class="header">
		        <h1>Liste des étudiants</h1>
		        <p>Consulter tous les étudiants inscrits</p>
		    </div>
		
		    <div class="filter-bar">
		        <label>Filtrer par spécialité :</label>
		        <form action="<%= request.getContextPath() %>/admin/liste_etudiants" method="get">
		            <select name="idSpe" onchange="this.form.submit()">
		                <option value="0">Toutes les spécialités</option>
		                <% for (Specialite spe : listeSpe) { %>
		                <option value="<%= spe.getIdSpe() %>" <%= String.valueOf(spe.getIdSpe()).equals(request.getParameter("idSpe")) ? "selected" : "" %>>
		                    <%= spe.getNom()+" - "+spe.getAnnee() %>
		                </option>
		                <% } %>
		            </select>
		        </form>
		    </div>
		
		    <div class="table-card">
		        <div class="table-header">
		            <span class="table-title">Étudiants inscrits</span>
		            <span class="count-badge"><%=listeEtu.size()%> étudiant(s)</span>
		        </div>
		        <table>
		            <thead>
			            <tr>
			                <th>Spécialité</th>
			                <th>Nom</th>
			                <th>Prénom</th>
			                <th>INE</th>
			            </tr>
		            </thead>
		            <tbody>
			            <% if (listeEtu.size() == 0) { %>
			            <tr>
			                <td colspan="4" style="text-align:center; padding: 40px;">Aucun étudiant trouvé</td>
			            </tr>
			            <% } else {
			                for (Etudiant etu : listeEtu) { %>
			            <tr>
			                <td><span class="badge badge-info"><%= etu.getSpe().getNom()+" - "+etu.getSpe().getAnnee() %></span></td>
			                <td><%= etu.getNom().toUpperCase() %></td>
			                <td><%= etu.getPrenom() %></td>
			                <td><%= etu.getIne() %></td>
			            </tr>
			            <% }
			            } %>
		            </tbody>
		        </table>
		    </div>
		</div>
		
		<!-- Tri alphabétique du tableau -->
		<script>
	        const headers = document.querySelectorAll("table th");	//cible toutes les entêtes
	        headers.forEach((header, index) => {
	            header.addEventListener("click", () => {
	                const tbody = header.closest("table").querySelector("tbody");
	                const rows = Array.from(tbody.querySelectorAll("tr"));
	                
	                // On ne trie pas s'il n'y a pas d'étudiants
	                if (rows.length <= 1 && rows[0].innerText.includes("Aucun")) return;
					
	                // tri selon asc ou desc de l'entête choisie
	                const isAsc = header.classList.contains("tri-asc");
	                headers.forEach(h => h.classList.remove("tri-asc", "tri-desc")); // enleve les tris des autres entêtes
	                rows.sort((a, b) => {
	                    const tA = a.cells[index].innerText.trim().toLowerCase();
	                    const tB = b.cells[index].innerText.trim().toLowerCase();
	                    return isAsc ? tB.localeCompare(tA) : tA.localeCompare(tB);
	                });
	                header.classList.add(isAsc ? "tri-desc" : "tri-asc");	//inverser le tri
	                tbody.append(...rows);	//permet l'actualisation (le tri) du tableau
	            });
	        });
	    </script>
	</body>
</html>