<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javabeans.Etudiant" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Centre d'aide - Étudiant</title>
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

        .color-example {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 600;
            margin: 0 4px;
        }

        .color-green { background: #dcfce7; color: #16a34a; }
        .color-yellow { background: #fef3c7; color: #ca8a04; }
        .color-red { background: #fee2e2; color: #dc2626; }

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
    Etudiant etu = (Etudiant) session.getAttribute("user");
    if (etu == null) {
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
        <a href="${pageContext.request.contextPath}/etudiant" class="nav-item">Accueil</a>
        <a href="${pageContext.request.contextPath}/etudiant/evaluer_module" class="nav-item">Évaluer</a>
              <a href="${pageContext.request.contextPath}/etudiant/aide" class="nav-item active">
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
        <h1>Centre d'aide - Espace Étudiant</h1>
        <p>Guide d'utilisation de votre espace personnel</p>
    </div>

    <!-- SECTION 1 : CONSULTER VOS NOTES -->
    <div class="help-section">
        <h2>
            <span class="step-number">1</span>
            Comment consulter vos notes
        </h2>

        <div class="help-content">
            <p>Vos notes sont accessibles directement depuis votre dashboard ou via le menu "Mes notes" :</p>

            <ul class="step-list">
                <li>Cliquez sur "Mes notes" dans le menu de gauche</li>
                <li>Utilisez le filtre en haut pour sélectionner un semestre spécifique</li>
                <li>Vos statistiques (moyenne, modules validés) s'actualisent automatiquement</li>
            </ul>
        </div>

        <img src="<%= request.getContextPath() %>/images/aide/etudiant_notes.png"
             alt="Capture d'écran : Mes notes"
             class="screenshot">

        <div class="tip-box">
            <strong>💡 Comprendre les couleurs :</strong>
            <p>Les notes sont colorées automatiquement :</p>
            <ul style="list-style: none; padding-left: 0; margin-top: 8px;">
                <li><span class="color-example color-green">15-20</span> Très bien</li>
                <li><span class="color-example color-yellow">10-14,99</span> Passable</li>
                <li><span class="color-example color-red">0-9,99</span> Insuffisant</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 2 : FILTRER PAR SEMESTRE -->
    <div class="help-section">
        <h2>
            <span class="step-number">2</span>
            Filtrer vos notes par semestre
        </h2>

        <div class="help-content">
            <p>Pour analyser vos résultats semestre par semestre :</p>

            <ul class="step-list">
                <li>Utilisez le menu déroulant "Semestre" en haut du tableau</li>
                <li>Sélectionnez le semestre qui vous intéresse (S1, S2, S3...)</li>
                <li>Le tableau ET les statistiques se mettent à jour automatiquement</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Astuce :</strong>
            Quand vous filtrez par semestre, la moyenne affichée devient la moyenne de CE semestre uniquement,
            pas la moyenne générale.
        </div>
    </div>

    <!-- SECTION 3 : ÉVALUER UN MODULE -->
    <div class="help-section">
        <h2>
            <span class="step-number">3</span>
            Comment évaluer un module
        </h2>

        <div class="help-content">
            <p>Votre avis compte ! Pour évaluer un module :</p>

            <ul class="step-list">
                <li>Cliquez sur "Évaluer un module" dans le menu</li>
                <li>Sélectionnez le module à évaluer (seuls les modules autorisés apparaissent)</li>
                <li>Notez les trois critères avec les étoiles (1 à 5)</li>
                <li>Indiquez le temps consacré par semaine</li>
                <li>Ajoutez un commentaire si vous le souhaitez (facultatif)</li>
                <li>Cliquez sur "Soumettre l'évaluation"</li>
            </ul>
        </div>

        <img src="<%= request.getContextPath() %>/images/aide/etudiant_evaluation.png"
             alt="Capture d'écran : Évaluation module"
             class="screenshot">

        <div class="tip-box">
            <strong>🔒 Vos évaluations sont 100% anonymes</strong>
            Les enseignants voient les moyennes et les commentaires, mais ne peuvent JAMAIS savoir qui a écrit quoi.
            Soyez honnête et constructif dans vos retours.
        </div>

        <div class="help-content" style="margin-top: 20px;">
            <p><strong>Signification des étoiles :</strong></p>
            <ul style="list-style: none; padding-left: 20px; margin-top: 8px;">
                <li>⭐ = Pas du tout satisfait</li>
                <li>⭐⭐ = Plutôt insatisfait</li>
                <li>⭐⭐⭐ = Moyennement satisfait</li>
                <li>⭐⭐⭐⭐ = Plutôt satisfait</li>
                <li>⭐⭐⭐⭐⭐ = Tout à fait satisfait</li>
            </ul>

            <p style="margin-top: 16px;"><strong>Temps consacré par semaine :</strong></p>
            <ul style="list-style: none; padding-left: 20px; margin-top: 8px;">
                <li>• Aucun temps</li>
                <li>• Moins d'1 heure</li>
                <li>• Entre 1 et 3 heures</li>
                <li>• Entre 3 et 5 heures</li>
                <li>• Plus de 5 heures</li>
            </ul>
        </div>
    </div>

    <!-- SECTION 4 : COMPRENDRE VOS STATISTIQUES -->
    <div class="help-section">
        <h2>
            <span class="step-number">4</span>
            Comprendre vos statistiques
        </h2>

        <div class="help-content">
            <p>Votre dashboard affiche plusieurs informations importantes :</p>

            <ul class="step-list">
                <li><strong>Moyenne générale :</strong> La moyenne de toutes vos notes</li>
                <li><strong>Modules suivis :</strong> Le nombre total de modules pour lesquels vous avez une note</li>
                <li><strong>Modules validés :</strong> Le nombre de modules où votre note est ≥ 10</li>
                <li><strong>Classement :</strong> Votre position dans votre promotion</li>
            </ul>
        </div>

        <div class="tip-box">
            <strong>💡 Astuce :</strong>
            Ces statistiques changent automatiquement si vous filtrez par semestre.
            Utilisez-les pour suivre votre progression !
        </div>
    </div>
</div>

</body>
</html>