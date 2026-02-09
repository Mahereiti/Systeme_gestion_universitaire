<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
	<head>
	    <meta charset="UTF-8">
	    <meta name="viewport" content="width=device-width, initial-scale=1.0">
	    <title>Centre d'aide - Administrateur</title>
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
	            max-width: 1200px;
	        }
	
	        .header {
	            margin-bottom: 32px;
	        }
	
	        .header h1 {
	            font-size: 28px;
	            font-weight: 700;
	            color: #0f172a;
	            margin-bottom: 8px;
	        }
	
	        .header p {
	            color: #64748b;
	            font-size: 15px;
	        }
	
	        .help-section {
	            background: white;
	            border: 1px solid #e5e7eb;
	            border-radius: 12px;
	            padding: 32px;
	            margin-bottom: 24px;
	        }
	
	        .help-section h2 {
	            font-size: 20px;
	            font-weight: 700;
	            color: #0f172a;
	            margin-bottom: 16px;
	            display: flex;
	            align-items: center;
	            gap: 10px;
	        }
	
	        .step-number {
	            width: 32px;
	            height: 32px;
	            background: #0ea5e9;
	            color: white;
	            border-radius: 50%;
	            display: flex;
	            align-items: center;
	            justify-content: center;
	            font-weight: 700;
	            font-size: 16px;
	        }
	
	        .help-content {
	            color: #475569;
	            line-height: 1.7;
	            margin-bottom: 20px;
	        }
	
	        .screenshot {
	            width: 100%;
	            max-width: 800px;
	            border: 2px solid #e5e7eb;
	            border-radius: 8px;
	            margin: 20px 0;
	            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
	        }
	
	        .tip-box {
	            background: #eff6ff;
	            border-left: 4px solid #0ea5e9;
	            padding: 16px;
	            border-radius: 6px;
	            margin: 16px 0;
	        }
	
	        .tip-box strong {
	            color: #0284c7;
	            display: block;
	            margin-bottom: 8px;
	        }
	
	        .step-list {
	            list-style: none;
	            padding-left: 0;
	        }
	
	        .step-list li {
	            padding: 8px 0;
	            padding-left: 28px;
	            position: relative;
	        }
	
	        .step-list li:before {
	            content: "→";
	            position: absolute;
	            left: 0;
	            color: #0ea5e9;
	            font-weight: bold;
	        }
	
	        @media (max-width: 768px) {
	            .sidebar {
	                display: none;
	            }
	            .main-content {
	                margin-left: 0;
	            }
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
		        <a href="${pageContext.request.contextPath}/admin/gestion_evaluation" class="nav-item">
		            Gestion des évaluations
		        </a>
	               <a href="${pageContext.request.contextPath}/admin/aide" class="nav-item active">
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
		        <h1>Centre d'aide - Espace Administrateur</h1>
		        <p>Guide complet d'utilisation de la plateforme de gestion des notes</p>
		    </div>
		
		    <!-- SECTION 1 : INSCRIRE UN ÉTUDIANT -->
		    <div class="help-section">
		        <h2>
		            <span class="step-number">1</span>
		            Comment inscrire un nouvel étudiant
		        </h2>
		
		        <div class="help-content">
		            <p>Pour inscrire un nouvel étudiant dans le système, suivez ces étapes :</p>
		
		            <ul class="step-list">
		                <li>Cliquez sur "Inscrire étudiant" dans le menu de gauche</li>
		                <li>Remplissez le formulaire avec les informations de l'étudiant</li>
		                <li>Sélectionnez la spécialité dans la liste déroulante</li>
		                <li>Saisissez le numéro INE (11 caractères alphanumériques)</li>
		                <li>Cliquez sur "Inscrire l'étudiant"</li>
		            </ul>
		        </div>
		
		        <img src="<%= request.getContextPath() %>/images/aide/admin_inscription.png"
		             alt="Capture d'écran : Inscription étudiant"
		             class="screenshot">
		
		        <div class="tip-box">
		            <strong>💡 Astuce importante :</strong>
		            Un mot de passe sera généré automatiquement et affiché une seule fois.
		            Notez-le pour le communiquer à l'étudiant.
		        </div>
		    </div>
		
		    <!-- SECTION 2 : SAISIR UNE NOTE -->
		    <div class="help-section">
		        <h2>
		            <span class="step-number">2</span>
		            Comment saisir une note
		        </h2>
		
		        <div class="help-content">
		            <p>Pour enregistrer la note d'un étudiant :</p>
		
		            <ul class="step-list">
		                <li>Accédez à "Saisir note" dans le menu</li>
		                <li>Sélectionnez l'étudiant dans la liste déroulante</li>
		                <li>Choisissez le module concerné</li>
		                <li>Entrez la note (entre 0 et 20, décimales autorisées)</li>
		                <li>Validez en cliquant sur "Enregistrer la note"</li>
		            </ul>
		        </div>
		
		        <img src="<%= request.getContextPath() %>/images/aide/admin_notes.png"
		             alt="Capture d'écran : Saisie de note"
		             class="screenshot">
		
		        <div class="tip-box">
		            <strong>💡 Astuce importante :</strong>
		            Les listes déroulantes affichent uniquement les étudiants et modules existants.
		            Impossible de faire une erreur de frappe.
		        </div>
		    </div>
		
		    <!-- SECTION 3 : FILTRER LES LISTES -->
		    <div class="help-section">
		        <h2>
		            <span class="step-number">3</span>
		            Comment utiliser les filtres
		        </h2>
		
		        <div class="help-content">
		            <p>Les listes peuvent être filtrées pour une recherche rapide :</p>
		
		            <p><strong>Liste des étudiants :</strong></p>
		            <ul class="step-list">
		                <li>Sélectionnez une spécialité dans le menu déroulant en haut</li>
		                <li>La liste se met à jour automatiquement</li>
		                <li>Cliquez sur les en-têtes de colonnes pour trier (A-Z ou Z-A)</li>
		            </ul>
		
		            <p><strong>Liste des notes :</strong></p>
		            <ul class="step-list">
		                <li>Combinez jusqu'à 3 filtres : module, semestre, note minimale</li>
		                <li>Les statistiques (moyenne, taux de réussite) se recalculent automatiquement</li>
		                <li>Le compteur indique le nombre de résultats affichés</li>
		            </ul>
		        </div>
		
		        <img src="<%= request.getContextPath() %>/images/aide/admin_filtres.png"
		             alt="Capture d'écran : Filtres"
		             class="screenshot">
		    </div>
		
		    <!-- SECTION 4 : GÉRER LES ÉVALUATIONS -->
		    <div class="help-section">
		        <h2>
		            <span class="step-number">4</span>
		            Comment gérer les périodes d'évaluation
		        </h2>
		
		        <div class="help-content">
		            <p>Pour contrôler quand les étudiants peuvent évaluer les modules :</p>
		
		            <ul class="step-list">
		                <li>Accédez à "Gestion évaluations" dans le menu</li>
		                <li>Pour chaque module, cliquez sur l'interrupteur pour activer/désactiver</li>
		                <li>Vert = évaluations ouvertes / Rouge = évaluations fermées</li>
		                <li>Utilisez "Tout ouvrir" ou "Tout fermer" pour gérer tous les modules d'un coup</li>
		            </ul>
		        </div>
		
		        <img src="<%= request.getContextPath() %>/images/aide/admin_evaluations.png"
		             alt="Capture d'écran : Gestion évaluations"
		             class="screenshot">
		
		        <div class="tip-box">
		            <strong>💡 Pourquoi c'est important :</strong>
		            Les étudiants ne voient que les modules autorisés dans leur formulaire d'évaluation.
		            Cela évite les évaluations prématurées avant la fin des cours.
		        </div>
		    </div>
		
		    <!-- SECTION 5 : TRI DES TABLEAUX -->
		    <div class="help-section">
		        <h2>
		            <span class="step-number">5</span>
		            Comment trier les tableaux
		        </h2>
		
		        <div class="help-content">
		            <p>Tous les tableaux permettent un tri alphabétique rapide :</p>
		
		            <ul class="step-list">
		                <li>Cliquez sur l'en-tête de la colonne que vous voulez trier</li>
		                <li>Premier clic : tri de A à Z</li>
		                <li>Deuxième clic : tri de Z à A</li>
		            </ul>
		        </div>
		
		        <div class="tip-box">
		            <strong>💡 Astuce :</strong>
		            Vous pouvez combiner les filtres ET le tri pour trouver rapidement ce que vous cherchez.
		        </div>
		    </div>
		</div>
	
	</body>
</html>