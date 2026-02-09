<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javabeans.Enseignant" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centre d'aide - Enseignant</title>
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
            background: #10b981;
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
            background: #d1fae5;
            border-left: 4px solid #10b981;
            padding: 16px;
            border-radius: 6px;
            margin: 16px 0;
        }

        .tip-box strong {
            color: #059669;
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
            color: #10b981;
            font-weight: bold;
        }

        .stat-example {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 16px;
            margin: 16px 0;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .stat-card {
            text-align: center;
            padding: 12px;
            background: white;
            border-radius: 6px;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 700;
            color: #10b981;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 12px;
            color: #6b7280;
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }
            .main-content {
                margin-left: 0;
            }
            .stat-example {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<%
    Enseignant ens = (Enseignant) session.getAttribute("user");
    if (ens == null) {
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
        <a href="${pageContext.request.contextPath}/enseignant" class="nav-item">Dashboard</a>
        <a href="${pageContext.request.contextPath}/enseignant/notes_module" class="nav-item">Notes</a>
              <a href="${pageContext.request.contextPath}/enseignant/aide" class="nav-item active">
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
        <h1>Centre d'aide - Espace Enseignant</h1>
        <p>Guide d'utilisation de votre espace pédagogique</p>
    </div>

    <!-- SECTION 1 : VUE D'ENSEMBLE DU DASHBOARD -->
    <div class="help-section">
        <h2>
            <span class="step-number">1</span>
            Vue d'ensemble de votre dashboard
        </h2>

        <div class="help-content">
            <p>Votre tableau de bord vous permet de suivre les évaluations de vos modules en un coup d'œil :</p>

            <ul class="step-list">
                <li>Accédez à votre dashboard en cliquant sur "Dashboard" dans le menu</li>
                <li>Sélectionnez un module dans le menu déroulant en haut</li>
                <li>Les graphiques et statistiques s'affichent automatiquement</li>
                <li>Les commentaires anonymes des étudiants apparaissent en bas</li>
            </ul>
        </div>

        <img src="<%= request.getContextPath() %>/images/aide/enseignant_dashboard.png"
             alt="Capture d'écran : Dashboard enseignant"
             class="screenshot">

        <div class="tip-box">
            <strong>💡 Astuce :</strong>
            Le dashboard se met à jour automatiquement dès que vous changez de module dans la liste déroulante.
            Pas besoin de cliquer sur un bouton "Valider".
        </div>
    </div>

    <!-- SECTION 2 : CONSULTER LES NOTES -->
    <div class="help-section">
        <h2>
            <span class="step-number">2</span>
            Comment consulter les notes de vos modules
        </h2>

        <div class="help-content">
            <p>Pour voir les résultats de vos étudiants :</p>

            <ul class="step-list">
                <li>Cliquez sur "Mes notes" dans le menu de gauche</li>
                <li>Sélectionnez le module que vous enseignez dans la liste déroulante</li>
                <li>Le tableau affiche tous les étudiants avec leurs notes</li>
                <li>Les statistiques de classe apparaissent en haut (moyenne, taux de réussite)</li>
            </ul>
        </div>

        <img src="<%= request.getContextPath() %>/images/aide/enseignant_notes.png"
             alt="Capture d'écran : Notes des modules"
             class="screenshot">

        <div class="help-content" style="margin-top: 20px;">
            <p><strong>Statistiques affichées :</strong></p>

            <div class="stat-example">
                <div class="stat-card">
                    <div class="stat-value">12.5</div>
                    <div class="stat-label">Moyenne de classe</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value">45</div>
                    <div class="stat-label">Nombre d'étudiants</div>
                </div>
                <div class="stat-card">
                    <div class="stat-value">82%</div>
                    <div class="stat-label">Taux de réussite</div>
                </div>
            </div>
        </div>

        <div class="tip-box">
            <strong>💡 Comprendre les couleurs :</strong>
            <p style="margin-top: 8px;">Les notes sont colorées automatiquement :</p>
            <ul style="list-style: none; padding-left: 0; margin-top: 8px;">
                <li>🟢 Vert : 15-20 (Très bien)</li>
                <li>🟡 Jaune : 10-14,99 (Passable)</li>
                <li>🔴 Rouge : 0-9,99 (Insuffisant)</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 3 : CONSULTER LES ÉVALUATIONS -->
    <div class="help-section">
        <h2>
            <span class="step-number">3</span>
            Comment consulter les évaluations de vos modules
        </h2>

        <div class="help-content">
            <p>Les étudiants évaluent vos modules sur trois critères. Pour consulter leurs retours :</p>

            <ul class="step-list">
                <li>Depuis le dashboard, sélectionnez le module à analyser</li>
                <li>Les graphiques affichent les moyennes par critère (sur 5 étoiles)</li>
                <li>Faites défiler pour lire les commentaires anonymes des étudiants</li>
            </ul>
        </div>

        <img src="<%= request.getContextPath() %>/images/aide/enseignant_evaluations.png"
             alt="Capture d'écran : Évaluations"
             class="screenshot">

        <div class="help-content" style="margin-top: 20px;">
            <p><strong>Les trois critères évalués par les étudiants :</strong></p>
            <ul class="step-list">
                <li><strong>Qualité des supports pédagogiques :</strong> Clarté des cours, qualité des documents, utilité des ressources</li>
                <li><strong>Qualité de l'équipe pédagogique :</strong> Pédagogie, disponibilité, réponses aux questions</li>
                <li><strong>Temps consacré au module :</strong> Charge de travail estimée par semaine</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>🔒 Anonymat garanti</strong>
            Les commentaires sont totalement anonymes. Vous ne pouvez pas savoir quel étudiant a écrit quoi.
            Utilisez ces retours pour améliorer votre enseignement.
        </div>
    </div>

    <!-- SECTION 4 : COMPRENDRE LES GRAPHIQUES -->
    <div class="help-section">
        <h2>
            <span class="step-number">4</span>
            Comprendre les graphiques d'évaluation
        </h2>

        <div class="help-content">
            <p>Les graphiques vous donnent une vision rapide de la satisfaction des étudiants :</p>

            <ul class="step-list">
                <li>Chaque critère est noté sur une échelle de 1 à 5 étoiles</li>
                <li>La moyenne s'affiche sous forme de graphique en barres ou circulaire</li>
                <li>Plus la note est élevée, plus les étudiants sont satisfaits</li>
            </ul>
        </div>

        <div class="help-content" style="margin-top: 20px;">
            <p><strong>Échelle de notation :</strong></p>
            <ul style="list-style: none; padding-left: 20px; margin-top: 8px;">
                <li>⭐ (1/5) = Pas du tout satisfait</li>
                <li>⭐⭐ (2/5) = Plutôt insatisfait</li>
                <li>⭐⭐⭐ (3/5) = Moyennement satisfait</li>
                <li>⭐⭐⭐⭐ (4/5) = Plutôt satisfait</li>
                <li>⭐⭐⭐⭐⭐ (5/5) = Tout à fait satisfait</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Interprétation :</strong>
            <ul style="list-style: none; padding-left: 0; margin-top: 8px;">
                <li>• Moyenne ≥ 4 : Très bonne satisfaction</li>
                <li>• Moyenne entre 3 et 4 : Satisfaction correcte</li>
                <li>• Moyenne < 3 : Points d'amélioration à identifier</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 5 : ANALYSER LES COMMENTAIRES -->
    <div class="help-section">
        <h2>
            <span class="step-number">5</span>
            Comment analyser les commentaires étudiants
        </h2>

        <div class="help-content">
            <p>Les commentaires libres vous donnent des retours détaillés :</p>

            <ul class="step-list">
                <li>Lisez tous les commentaires pour identifier les tendances</li>
                <li>Repérez les points forts souvent mentionnés</li>
                <li>Identifiez les axes d'amélioration récurrents</li>
                <li>Utilisez ces retours pour ajuster votre pédagogie</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Conseils d'utilisation :</strong>
            <ul style="list-style: none; padding-left: 0; margin-top: 8px;">
                <li>• Ne vous focalisez pas sur un seul commentaire négatif isolé</li>
                <li>• Cherchez les retours qui se répètent plusieurs fois</li>
                <li>• Les étudiants sont constructifs dans la majorité des cas</li>
                <li>• Utilisez ces retours pour votre amélioration continue</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 6 : FILTRER PAR MODULE -->
    <div class="help-section">
        <h2>
            <span class="step-number">6</span>
            Filtrer les informations par module
        </h2>

        <div class="help-content">
            <p>Vous enseignez plusieurs modules ? Voici comment naviguer entre eux :</p>

            <ul class="step-list">
                <li>Utilisez le menu déroulant en haut de chaque page</li>
                <li>Sélectionnez le module qui vous intéresse</li>
                <li>Les données (notes, évaluations, statistiques) se mettent à jour automatiquement</li>
                <li>Vous pouvez changer de module autant de fois que nécessaire</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Navigation rapide :</strong>
            Le menu déroulant affiche uniquement les modules que vous enseignez.
            Vous ne voyez pas les modules des autres enseignants.
        </div>
    </div>

    <!-- SECTION 7 : TRI DES TABLEAUX -->
    <div class="help-section">
        <h2>
            <span class="step-number">7</span>
            Trier les tableaux de notes
        </h2>

        <div class="help-content">
            <p>Pour faciliter l'analyse des résultats :</p>

            <ul class="step-list">
                <li>Cliquez sur l'en-tête de n'importe quelle colonne</li>
                <li>Premier clic : tri de A à Z (ou notes croissantes)</li>
                <li>Deuxième clic : tri inverse de Z à A (ou notes décroissantes)</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Utilisations pratiques :</strong>
            <ul style="list-style: none; padding-left: 0; margin-top: 8px;">
                <li>• Triez par nom pour trouver un étudiant rapidement</li>
                <li>• Triez par note pour voir les meilleurs résultats en premier</li>
                <li>• Triez par spécialité si vous enseignez à plusieurs promotions</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 8 : QUESTIONS FRÉQUENTES -->
    <div class="help-section">
        <h2>
            <span class="step-number">8</span>
            Questions fréquentes
        </h2>

        <div class="help-content">
            <p><strong>Q : Pourquoi je ne vois pas d'évaluations pour mon module ?</strong></p>
            <p style="margin-left: 20px; margin-bottom: 12px;">
                R : L'administration doit d'abord ouvrir les évaluations pour votre module.
                Si les évaluations sont fermées, aucun étudiant ne peut évaluer.
            </p>

            <p><strong>Q : Puis-je savoir qui a écrit tel commentaire ?</strong></p>
            <p style="margin-left: 20px; margin-bottom: 12px;">
                R : Non, les évaluations sont totalement anonymes pour garantir la liberté d'expression des étudiants.
            </p>

            <p><strong>Q : Combien d'étudiants ont évalué mon module ?</strong></p>
            <p style="margin-left: 20px; margin-bottom: 12px;">
                R : Le nombre de commentaires affichés correspond au nombre d'évaluations reçues.
                Tous les étudiants n'évaluent pas forcément.
            </p>

            <p><strong>Q : Les statistiques de notes incluent-elles tous mes étudiants ?</strong></p>
            <p style="margin-left: 20px; margin-bottom: 12px;">
                R : Oui, la page "Mes notes" affiche tous les étudiants qui ont une note dans le module sélectionné.
            </p>

            <p><strong>Q : Puis-je exporter les données ?</strong></p>
            <p style="margin-left: 20px; margin-bottom: 12px;">
                R : Actuellement, vous pouvez copier-coller les tableaux dans Excel ou prendre des captures d'écran des graphiques.
            </p>
        </div>
    </div>

</div>

</body>
</html>