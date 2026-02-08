<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Note" %>
<%@ page import="javabeans.Enseignant" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <title>UPHF Enseignant - Notes</title>
	    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
	    <style>
	        * {
	            margin: 0;
	            padding: 0;
	            box-sizing: border-box;
	        }
	
	        body {
	            font-family: 'Inter', sans-serif;
	            background: #f8fafc;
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
	            min-width: 250px;
	        }
	
	        .table-card {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 8px;
	            overflow: hidden;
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
	    </style>
	</head>
	<body>
		<%
		    Enseignant ens = (Enseignant) session.getAttribute("user");
		    if (ens == null) {
		        response.sendRedirect(request.getContextPath() + "/connexion");
		        return;
		    }
		
		    ArrayList<Module> listeMesMod = (ArrayList<Module>) request.getAttribute("listeMesMod");
		    ArrayList<Note> listeNotes = (ArrayList<Note>) request.getAttribute("listeNotes");
		%>
		
		<div class="sidebar">
		    <div class="sidebar-header">
		        <div class="logo">
		            <div class="logo-icon">U</div>
		            <span class="logo-text">UPHF</span>
		        </div>
		    </div>
		
		    <div class="nav-section">
		        <a href="${pageContext.request.contextPath}/enseignant" class="nav-item">Dashboard</a>
		        <a href="${pageContext.request.contextPath}/enseignant/notes_module" class="nav-item active">Notes</a>
                <a href="${pageContext.request.contextPath}/enseignant/aide" class="nav-item">
                    <span style="margin-right: 8px;">❓</span> Aide
                </a>
		        <a href="${pageContext.request.contextPath}/enseignant/logout" class="nav-item">Déconnexion</a>
		    </div>
		    
		    <div class="sidebar-footer">
		        <div class="user-card">
		            <div class="user-avatar"><%=ens.getPrenom().charAt(0)+""+ens.getNom().charAt(0) %></div>
		            <div class="user-info">
		                <h4><%= ens.getPrenom()+" "+ens.getNom()%></h4>
		                <p>Enseignant</p>
		            </div>
		        </div>
		    </div>
		</div>
		
		<div class="main-content">
		    <div class="header">
		        <h1>Notes de mes modules</h1>
		        <p>Consulter les notes des étudiants dans vos modules</p>
		    </div>
		
		    <div class="filter-bar">
		        <form action="<%= request.getContextPath() %>/enseignant/notes_module" method="get">
		            <label>Sélectionner un module :</label>
		            <select name="idMod" onchange="this.form.submit()">
		                <option value="0">Tous les modules...</option>
		                <% for (Module mod : listeMesMod) { %>
			                <option value="<%= mod.getIdMod() %>"
			                <%= (request.getParameter("idMod")!=null && request.getParameter("idMod").equals(String.valueOf(mod.getIdMod()))) ? "selected" : "" %>>
			                    <%= mod.getNomMod() %>
			                </option>
		                <% } %>
		            </select>
		        </form>
		    </div>
		    
		    <div class="table-card">
		        <table>
		            <thead>
			            <tr>
			                <th>Spécialité</th>
			                <th>Module</th>
			                <th>Étudiant</th>
			                <th>INE</th>
			                <th>Note</th>
			                <th>Statut</th>
			            </tr>
		            </thead>
		            <tbody>
		            <% if (listeNotes.isEmpty()) { %>
			            <tr>
			                <td colspan="5" style="text-align:center; padding:40px;">
			                    Sélectionnez un module pour voir les notes
			                </td>
			            </tr>
		            <% } else {
		                for (Note note : listeNotes) {
		                    double valeur = note.getValeur();
		                    String classe;
		                    if (valeur >= 15) classe = "note-good";
		                    else if (valeur >= 10) classe = "note-average";
		                    else classe = "note-bad";
		            %>
			            <tr>
			                <td><%= note.getEtu().getSpe().getNom() %></td>
			                <td><%= note.getMod().getNomMod() %></td>
			                <td><%= note.getEtu().getNom().toUpperCase() %> <%= note.getEtu().getPrenom() %></td>
			                <td><%= note.getEtu().getIne() %></td>
			                <td><span class="note-badge <%= classe %>"><%= valeur %></span></td>
			                <td>
			                    <% if (valeur >= 10) { %>
			                    <span style="color:#16a34a;font-weight:600;">Validé</span>
			                    <% } else { %>
			                    <span style="color:#dc2626;font-weight:600;">Non validé</span>
			                    <% } %>
			                </td>
			            </tr>
			            <% } } %>
		            </tbody>
		        </table>
		    </div>
		</div>
				
		<!-- Tri alphabétique du tableau -->
		<script>
	        const headers = document.querySelectorAll("th");	//cible toutes les entêtes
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
