<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Etudiant" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>UPHF - Évaluer un module</title>
	    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
	
	    <style>
	        * {
	            margin: 0;
	            padding: 0;
	            box-sizing: border-box;
	        }
	
	        body {
	            font-family: 'Inter', system-ui, sans-serif;
	            background: #f8fafc;
	            display: flex;
	            min-height: 100vh;
	            color: #0f172a;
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
	        }
	
	        .form-card {
	            background: #ffffff;
	            border: 1px solid #e5e7eb;
	            border-radius: 10px;
	            padding: 36px;
	            max-width: 760px;
	        }
	
	        .alert-success {
	            background: #dcfce7;
	            border: 1px solid #86efac;
	            color: #166534;
	            padding: 14px 16px;
	            border-radius: 8px;
	            margin-bottom: 24px;
	            font-size: 14px;
	        }
	
	        .alert-error {
	            background: #fee2e2;
	            border: 1px solid #fca5a5;
	            color: #991b1b;
	            padding: 14px 16px;
	            border-radius: 8px;
	            margin-bottom: 24px;
	            font-size: 14px;
	        }
	
	        .alert-warning {
	            background: #fef3c7;
	            border: 1px solid #fde047;
	            color: #854d0e;
	            padding: 14px 16px;
	            border-radius: 8px;
	            margin-bottom: 24px;
	            font-size: 14px;
	        }
	
	        .form-group {
	            margin-bottom: 32px;
	        }
	
	        label {
	            display: block;
	            font-weight: 600;
	            margin-bottom: 10px;
	            font-size: 15px;
	        }
	
	        select, textarea {
	            width: 100%;
	            padding: 12px;
	            border: 1px solid #d1d5db;
	            border-radius: 6px;
	            font-size: 14px;
	            font-family: inherit;
	        }
	
	        textarea {
	            min-height: 120px;
	            resize: vertical;
	        }
	
	        textarea:focus, select:focus {
	            outline: none;
	            border-color: #0ea5e9;
	            box-shadow: 0 0 0 3px rgba(14,165,233,.15);
	        }
	
	        .rating {
	            display: flex;
	            flex-direction: row-reverse;
	            justify-content: flex-end;
	            gap: 6px;
	        }
	
	        .rating input {
	            display: none;
	        }
	        
	        .rating-legend {
                font-size: 11px;
                color: #94a3b8;
                margin-top: 4px;
                line-height: 1.4;
            }
	
	        .star {
	            font-size: 28px;
	            color: #cbd5e1;
	            cursor: pointer;
	            transition: color 0.2s;
	        }
	
	        .star:hover,
	        .star:hover ~ .star {
	            color: #0ea5e9;
	        }
	
	        .rating input:checked ~ .star {
	            color: #0ea5e9;
	        }
	
	        .form-help {
	            font-size: 12px;
	            color: #64748b;
	            margin-top: 6px;
	        }
	
	        .form-actions {
	            display: flex;
	            gap: 12px;
	            margin-top: 36px;
	            padding-top: 24px;
	            border-top: 1px solid #f1f5f9;
	        }
	
	        .btn {
	            padding: 12px 26px;
	            border-radius: 6px;
	            font-size: 14px;
	            font-weight: 600;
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
	
	        .btn-primary:disabled {
	            background: #94a3b8;
	            cursor: not-allowed;
	        }
	
	        .btn-secondary {
	            background: #f1f5f9;
	            color: #334155;
	        }
	
	        .btn-secondary:hover {
	            background: #e5e7eb;
	        }
	        
	    </style>
	</head>
	<body>
		<%
		    Etudiant etu = (Etudiant) session.getAttribute("user");
		    if (etu == null) {
		        response.sendRedirect(request.getContextPath() + "/connexion");
		        return;
		    }
		
		    ArrayList<Module> listeMod = (ArrayList<Module>) request.getAttribute("listeMod");
		%>
		
		<div class="sidebar">
		    <div class="sidebar-header">
		        <div class="logo">
		            <div class="logo-icon">U</div>
		            <span class="logo-text">UPHF</span>
		        </div>
		    </div>
		
		    <div class="nav-section">
		        <a href="${pageContext.request.contextPath}/etudiant" class="nav-item">Accueil</a>
		        <a href="${pageContext.request.contextPath}/etudiant/evaluer_module" class="nav-item active">Évaluer</a>
                <a href="${pageContext.request.contextPath}/etudiant/aide" class="nav-item">
                    <span style="margin-right: 8px;">❓</span> Aide
                </a>
		        <a href="${pageContext.request.contextPath}/etudiant/logout" class="nav-item">Déconnexion</a>
		    </div>
		
		    <div class="sidebar-footer">
		        <div class="user-card">
		            <div class="user-avatar"><%=etu.getPrenom().charAt(0)+""+etu.getNom().charAt(0) %></div>
		            <div class="user-info">
		                <h4><%= etu.getPrenom()+" "+etu.getNom()%></h4>
		                <p>Étudiant - INE <%= etu.getIne()%></p>
		            </div>
		        </div>
		    </div>
		</div>
		
		<div class="main-content">
		    <div class="header">
		        <h1>Évaluation pédagogique</h1>
		    </div>
		
		    <div class="form-card">
		        <!-- Affichage succes ou erreur saisie note -->
				<% if (request.getAttribute("msgSucces") != null) { %>
				    <div class="alert alert-success"><%= request.getAttribute("msgSucces") %></div>
				<% } %>
				<% if (request.getAttribute("msgErreur") != null) { %>
				    <div class="alert alert-error"><%= request.getAttribute("msgErreur") %></div>
				<% } %>
				<% if (listeMod.size()==0) { %>
				    <div class="alert alert-warning">Aucun Module ouvert pour le moment...</div>
				<% } %>
		
		        <form action="<%= request.getContextPath() %>/etudiant/evaluer_module" method="POST">
		            <div class="form-group">
		                <label>Module à évaluer</label>
		                <select name="idMod" required <%= listeMod.size() == 0 ? "disabled" : "" %>>
		                    <option value="">Sélectionner un module</option>
		                    <% for (Module mod : listeMod) { %>
		                    <option value="<%= mod.getIdMod() %>"><%= mod.getIdMod() %> – <%= mod.getNomMod() %></option>
		                    <% } %>
		                </select>
		                <p class="form-help">Seuls les modules autorisés par l'administration sont affichés</p>
		            </div>
		
		            <div class="form-group">
		                <label>Qualité des supports pédagogiques</label>
		                <div class="rating">
		                    <input type="radio" name="qualiteSupport" value="5" id="s5" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="s5" class="star">★</label>
		                    <input type="radio" name="qualiteSupport" value="4" id="s4" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="s4" class="star">★</label>
		                    <input type="radio" name="qualiteSupport" value="3" id="s3" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="s3" class="star">★</label>
		                    <input type="radio" name="qualiteSupport" value="2" id="s2" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="s2" class="star">★</label>
		                    <input type="radio" name="qualiteSupport" value="1" id="s1" required <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="s1" class="star">★</label>
		                </div>
		                <div class="rating-legend">
						    1: Pas du tout satisfait | 2: Plutôt insatisfait | 3: Moyennement satisfait | 4: Plutôt satisfait | 5: Tout à fait satisfait
						</div>
		            </div>
		
		            <div class="form-group">
		                <label>Qualité de l'équipe pédagogique</label>
		                <div class="rating">
		                    <input type="radio" name="qualiteEquipe" value="5" id="e5" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="e5" class="star">★</label>
		                    <input type="radio" name="qualiteEquipe" value="4" id="e4" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="e4" class="star">★</label>
		                    <input type="radio" name="qualiteEquipe" value="3" id="e3" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="e3" class="star">★</label>
		                    <input type="radio" name="qualiteEquipe" value="2" id="e2" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="e2" class="star">★</label>
		                    <input type="radio" name="qualiteEquipe" value="1" id="e1" required <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="e1" class="star">★</label>
		                </div>
		                <div class="rating-legend">
						    1: Pas du tout satisfait | 2: Plutôt insatisfait | 3: Moyennement satisfait | 4: Plutôt satisfait | 5: Tout à fait satisfait
						</div>
		            </div>
		
		            <div class="form-group">
		                <label>Temps consacré au module par semaine</label>
		                <div class="rating">
		                    <input type="radio" name="tempsTravail" value="5" id="t5" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="t5" class="star">★</label>
		                    <input type="radio" name="tempsTravail" value="4" id="t4" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="t4" class="star">★</label>
		                    <input type="radio" name="tempsTravail" value="3" id="t3" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="t3" class="star">★</label>
		                    <input type="radio" name="tempsTravail" value="2" id="t2" <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="t2" class="star">★</label>
		                    <input type="radio" name="tempsTravail" value="1" id="t1" required <%= listeMod.size() == 0 ? "disabled" : "" %>><label for="t1" class="star">★</label>
		                </div>
		                <div class="rating-legend">
						    1: 0h &emsp;|&emsp;2: &lt;1h &emsp;|&emsp; 3: 1h à 2h &emsp;|&emsp; 4: 2h à 4h &emsp;|&emsp; 5: &gt;5h
						</div>
		            </div>
		
		            <div class="form-group">
		                <label>Commentaire (optionnel)</label>
		                <textarea name="commentaire" placeholder="Suggestions, points forts, axes d'amélioration…" <%= listeMod.size() == 0 ? "disabled" : "" %>></textarea>
		                <p class="form-help">Les commentaires sont anonymes</p>
		            </div>
		
		            <div class="form-actions">
		                <button type="submit" class="btn btn-primary" <%= listeMod.size() == 0 ? "disabled" : "" %>>Soumettre l'évaluation</button>
		                <a href="<%= request.getContextPath() %>/etudiant" class="btn btn-secondary">Annuler</a>
		            </div>
		        </form>
		    </div>
		</div>
	
	</body>
</html>