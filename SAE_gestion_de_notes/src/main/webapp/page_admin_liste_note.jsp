<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Map" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Note" %>
<%@ page import="javabeans.Admin" %>
<%@ page import="javabeans.Specialite" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>Liste des notes - UPHF Admin</title>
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
	        }
	
	        .filter-grid {
	            display: grid;
	            grid-template-columns: repeat(3, 1fr);
	            gap: 16px;
	            align-items: end;
	        }
	
	        .filter-group {
	            display: flex;
	            flex-direction: column;
	            gap: 8px;
	        }
	
	        .filter-group label {
	            font-weight: 600;
	            font-size: 13px;
	            color: #374151;
	        }
	
	        .filter-group select {
	            padding: 8px 12px;
	            border: 1px solid #d1d5db;
	            border-radius: 6px;
	            font-size: 14px;
	            font-family: inherit;
	        }
	
	        .filter-group select:focus {
	            outline: none;
	            border-color: #0ea5e9;
	            box-shadow: 0 0 0 3px rgba(14,165,233,.1);
	        }
	
	        .stats-bar {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            padding: 20px;
	            margin-bottom: 24px;
	            display: grid;
	            grid-template-columns: repeat(4, 1fr);
	            gap: 20px;
	        }
	
	        .stat-item {
	            text-align: center;
	        }
	
	        .stat-value {
	            font-size: 28px;
	            font-weight: 700;
	            color: #0ea5e9;
	            margin-bottom: 4px;
	        }
	
	        .stat-label {
	            font-size: 12px;
	            color: #6b7280;
	            text-transform: uppercase;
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
	
	        .count-badge {
	            background: #f1f5f9;
	            color: #475569;
	            padding: 4px 12px;
	            border-radius: 6px;
	            font-size: 13px;
	            font-weight: 600;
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
	            letter-spacing: 0.5px;cursor: pointer;
			}
			
			th:hover {
			    background: #f1f5f9;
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
	
	        .note-good { background: #dcfce7; color: #16a34a; }
	        .note-average { background: #fef3c7; color: #ca8a04; }
	        .note-bad { background: #fee2e2; color: #dc2626; }
	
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
	    </style>
	</head>
	<body>
		<%
		    Admin admin = (Admin) session.getAttribute("user");
		    if (admin == null) {
		        response.sendRedirect(request.getContextPath() + "/connexion");
		        return;
		    }
		    
		    ArrayList<Specialite> listeSpe = (ArrayList<Specialite>) request.getAttribute("listeSpe");
		    ArrayList<Module> listeMod = (ArrayList<Module>) request.getAttribute("listeMod");
		    ArrayList<Note> listeNotes = (ArrayList<Note>) request.getAttribute("listeNotes");
		    Map<String, Double> listeStatsNotes = (Map<String, Double>) request.getAttribute("listeStatsNotes");
		
		    double moyenne = listeStatsNotes.get("moyenne");
		    int nbNotes = listeStatsNotes.get("nbNotes").intValue();
		    int nbNotesValides = listeStatsNotes.get("nbNotesValides").intValue();
		    double tauxReussite = listeStatsNotes.get("tauxReussite");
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
			        <a href="${pageContext.request.contextPath}/admin/liste_notes" class="nav-item active">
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
		        <h1>Liste des notes</h1>
		        <p>Consulter toutes les notes avec filtres avancés</p>
		    </div>
		
		    <div class="filter-bar">
		        <form action="<%= request.getContextPath() %>/admin/liste_notes" method="get">
		            <div class="filter-grid">
		                <div class="filter-group">
		                    <label>Spécialité</label>
		                    <select name="specialite" onchange="this.form.submit()">
		                        <option value="Tous">Toutes les spécialités</option>
		                        <% for (Specialite spe : listeSpe) { %>
		                        <option value="<%= spe.getIdSpe() %>"
		                                <%= String.valueOf(spe.getIdSpe()).equals(request.getParameter("specialite")) ? "selected" : "" %>>
		                            <%= spe.getNom()+" - "+spe.getAnnee() %>
		                        </option>
		                        <% } %>
		                    </select>
		                </div>
		
		                <div class="filter-group">
		                    <label>Module</label>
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
		
		                <div class="filter-group">
		                    <label>Semestre</label>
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
		            </div>
		        </form>
		    </div>
		
		    <% if (listeNotes.size() > 0) { %>
			    <div class="stats-bar">
			        <div class="stat-item">
			            <div class="stat-value"><%= moyenne != 0 ? String.format("%.2f", moyenne) : "-" %></div>
			            <div class="stat-label">Moyenne générale</div>
			        </div>
			        <div class="stat-item">
			            <div class="stat-value"><%= nbNotes != 0 ? nbNotes : 0 %></div>
			            <div class="stat-label">Total notes</div>
			        </div>
			        <div class="stat-item">
			            <div class="stat-value"><%= nbNotesValides != 0 ? nbNotesValides : 0 %></div>
			            <div class="stat-label">Notes ≥ 10</div>
			        </div>
			        <div class="stat-item">
			            <div class="stat-value"><%= tauxReussite != 0 ? String.format("%.0f%%", tauxReussite) : "-" %></div>
			            <div class="stat-label">Taux de réussite</div>
			        </div>
			    </div>
		    <% } %>
		
		    <div class="table-card">
		        <div class="table-header">
		            <span class="table-title">Résultats</span>
		            <span class="count-badge"><%= listeNotes.size() %> note(s)</span>
		        </div>
		        <table>
		            <thead>
			            <tr>
			                <th>Spécialité</th>
			                <th>Semestre</th>
			                <th>Module</th>
			                <th>Étudiant</th>
			                <th>INE</th>
			                <th>Note</th>
			            </tr>
		            </thead>
		            <tbody>
			            <% if (listeNotes.size() == 0) { %>
			            <tr>
			                <td colspan="6" style="text-align:center; padding: 40px;">
			                    <% if (request.getParameter("module") != null ||
			                            request.getParameter("semestre") != null ) { %>
			                    Aucune note ne correspond aux filtres sélectionnés
			                    <% } else { %>
			                    Aucune note enregistrée dans le système
			                    <% } %>
			                </td>
			            </tr>
			            <% } else {
			            	for (Note note : listeNotes) { %>
			            	<tr>
			            	    <td>
			            	        <span class="badge badge-info">
			            	            <%= (note.getEtu() != null && note.getEtu().getSpe() != null) ? 
			            	                note.getEtu().getSpe().getNom() + " - " + note.getEtu().getSpe().getAnnee() : "-" %>
			            	        </span>
			            	    </td>
			            	    <td><%= (note.getMod() != null) ? note.getMod().getSemestre() : "-" %></td>
			            	    <td><%= (note.getMod() != null) ? note.getMod().getNomMod() : "-" %></td>
			            	    <td>
			            	        <% if (note.getEtu() != null) { %>
			            	            <%= note.getEtu().getNom().toUpperCase() %> <%= note.getEtu().getPrenom() %>
			            	        <% } else { %>
			            	            Étudiant supprimé (ID: <%= note.getIdUser() %>)
			            	        <% } %>
			            	    </td>
			            	    <td><%= (note.getEtu() != null) ? note.getEtu().getIne() : "-" %></td>
			            	    <td>
				                    <%
				                        double valeur = note.getValeur();
				                        String classe = "";
				                        if (valeur >= 15) {
				                            classe = "note-good";
				                        } else if (valeur >= 10) {
				                            classe = "note-average";
				                        } else {
				                            classe = "note-bad";
				                        }
				                    %>
				                    <span class="note-badge <%= classe %>"><%= valeur %>/20</span>
				                </td>
			            	</tr>
			            <% }} %>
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