<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Évaluer un module - UPHF</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #fafafa;
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 260px;
            background: #ffffff;
            border-right: 1px solid #e5e7eb;
            padding: 20px 0;
            position: fixed;
            height: 100vh;
        }

        .logo {
            padding: 0 20px 20px;
            border-bottom: 1px solid #f3f4f6;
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
        }

        .nav-section {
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
            font-size: 14px;
            font-weight: 500;
        }

        .nav-item:hover {
            background: #f9fafb;
        }

        .nav-item.active {
            background: #eff6ff;
            color: #0ea5e9;
        }

        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 24px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 24px;
        }

        .form-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 32px;
            max-width: 700px;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 24px;
            font-size: 14px;
        }

        .alert-success {
            background: #dcfce7;
            color: #16a34a;
            border: 1px solid #86efac;
        }

        .form-group {
            margin-bottom: 28px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #0f172a;
            margin-bottom: 12px;
            font-size: 15px;
        }

        .form-group select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
        }

        .rating-group {
            display: flex;
            gap: 12px;
        }

        .rating-option {
            flex: 1;
        }

        .rating-option input[type="radio"] {
            display: none;
        }

        .rating-label {
            display: block;
            padding: 16px 12px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
            font-weight: 500;
        }

        .rating-option input[type="radio"]:checked + .rating-label {
            background: #0ea5e9;
            border-color: #0ea5e9;
            color: white;
        }

        .rating-label:hover {
            border-color: #0ea5e9;
        }

        textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
            min-height: 120px;
            resize: vertical;
        }

        textarea:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }

        .btn {
            padding: 12px 24px;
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

        .btn-secondary {
            background: #f3f4f6;
            color: #374151;
            margin-left: 12px;
        }

        @media (max-width: 768px) {
            .sidebar { display: none; }
            .main-content { margin-left: 0; }
            .rating-group { flex-direction: column; }
        }
    </style>
</head>
<body>
<div class="sidebar">
    <div class="logo">
        <div class="logo-icon">U</div>
        <span style="font-weight: 700;">UPHF</span>
    </div>
    <div class="nav-section">
        <a href="${pageContext.request.contextPath}/etudiant" class="nav-item">Accueil</a>
        <a href="${pageContext.request.contextPath}/etudiant/evaluer_module" class="nav-item active">Évaluer</a>
        <a href="${pageContext.request.contextPath}/etudiant/logout" class="nav-item">Déconnexion</a>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Évaluer un module</h1>
    </div>

    <div class="form-card">
        <c:if test="${not empty param.success}">
            <div class="alert alert-success">Merci ! Votre évaluation a été enregistrée.</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/etudiant/evaluer_module" method="POST">
            <div class="form-group">
                <label>Module à évaluer</label>
                <select name="module_id" required>
                    <option value="">Sélectionner un module...</option>
                    <c:forEach var="note" items="${listeNotes}">
                        <option value="${note.module.idMod}">
                                ${note.module.intituleMod} (S${note.module.semestre})
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Qualité des supports pédagogiques</label>
                <div class="rating-group">
                    <c:forEach var="i" begin="1" end="5">
                        <div class="rating-option">
                            <input type="radio" name="qualite_support" value="${i}" id="support${i}" ${i == 1 ? 'required' : ''}>
                            <label for="support${i}" class="rating-label">${i}</label>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <div class="form-group">
                <label>Qualité de l'équipe pédagogique</label>
                <div class="rating-group">
                    <c:forEach var="i" begin="1" end="5">
                        <div class="rating-option">
                            <input type="radio" name="qualite_equipe" value="${i}" id="equipe${i}" ${i == 1 ? 'required' : ''}>
                            <label for="equipe${i}" class="rating-label">${i}</label>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <div class="form-group">
                <label>Temps consacré au module</label>
                <div class="rating-group">
                    <c:forEach var="i" begin="1" end="5">
                        <div class="rating-option">
                            <input type="radio" name="temps_travail" value="${i}" id="temps${i}" ${i == 1 ? 'required' : ''}>
                            <label for="temps${i}" class="rating-label">${i}</label>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <div class="form-group">
                <label>Commentaire (optionnel)</label>
                <textarea name="commentaire" placeholder="Votre retour..."></textarea>
            </div>

            <div style="margin-top: 32px; padding-top: 24px; border-top: 1px solid #f3f4f6;">
                <button type="submit" class="btn btn-primary">Envoyer</button>
                <a href="${pageContext.request.contextPath}/etudiant" class="btn btn-secondary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>