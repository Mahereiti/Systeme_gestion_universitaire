<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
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
            font-size: 18px;
        }

        .logo-text {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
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
            transition: all 0.15s;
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
        <a href="${pageContext.request.contextPath}/enseignant/evaluations" class="nav-item">
            Évaluations
        </a>
        <a href="${pageContext.request.contextPath}/enseignant/logout" class="nav-item">
            Déconnexion
        </a>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Espace Enseignant</h1>
        <p>Prof. Dupont - Département Informatique</p>
    </div>

    <div class="modules-grid">
        <div class="module-card" onclick="location.href='${pageContext.request.contextPath}/enseignant/notes_module&module_id=1'">
            <div class="module-header">
                <div>
                    <div class="module-title">Programmation Java</div>
                    <div class="module-code">INFO301</div>
                </div>
                <span class="module-badge">S3</span>
            </div>
            <div class="module-stats">
                <div class="stat">
                    <div class="stat-value">42</div>
                    <div class="stat-label">Étudiants</div>
                </div>
                <div class="stat">
                    <div class="stat-value">14.2</div>
                    <div class="stat-label">Moyenne</div>
                </div>
                <div class="stat">
                    <div class="stat-value">4.2/5</div>
                    <div class="stat-label">Satisfaction</div>
                </div>
            </div>
        </div>

        <div class="module-card" onclick="location.href='${pageContext.request.contextPath}/enseignant/notes_module&module_id=2'">
            <div class="module-header">
                <div>
                    <div class="module-title">Base de données</div>
                    <div class="module-code">INFO302</div>
                </div>
                <span class="module-badge">S3</span>
            </div>
            <div class="module-stats">
                <div class="stat">
                    <div class="stat-value">38</div>
                    <div class="stat-label">Étudiants</div>
                </div>
                <div class="stat">
                    <div class="stat-value">13.8</div>
                    <div class="stat-label">Moyenne</div>
                </div>
                <div class="stat">
                    <div class="stat-value">4.5/5</div>
                    <div class="stat-label">Satisfaction</div>
                </div>
            </div>
        </div>

        <div class="module-card" onclick="location.href='${pageContext.request.contextPath}/enseignant/notes_module&module_id=3'">
            <div class="module-header">
                <div>
                    <div class="module-title">Algorithmique</div>
                    <div class="module-code">INFO201</div>
                </div>
                <span class="module-badge">S2</span>
            </div>
            <div class="module-stats">
                <div class="stat">
                    <div class="stat-value">45</div>
                    <div class="stat-label">Étudiants</div>
                </div>
                <div class="stat">
                    <div class="stat-value">12.5</div>
                    <div class="stat-label">Moyenne</div>
                </div>
                <div class="stat">
                    <div class="stat-value">3.8/5</div>
                    <div class="stat-label">Satisfaction</div>
                </div>
            </div>
        </div>
    </div>

    <div class="evaluations-section">
        <div class="section-header">
            <h2 class="section-title">Évaluations des étudiants</h2>
            <select class="filter-select">
                <option>Tous les modules</option>
                <option selected>Programmation Java</option>
                <option>Base de données</option>
                <option>Algorithmique</option>
            </select>
        </div>

        <div class="eval-grid">
            <div class="eval-item">
                <div class="eval-label">Qualité des supports</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 85%">4.2/5</div>
                </div>
            </div>

            <div class="eval-item">
                <div class="eval-label">Qualité pédagogique</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 90%">4.5/5</div>
                </div>
            </div>

            <div class="eval-item">
                <div class="eval-label">Temps de travail requis</div>
                <div class="progress-bar">
                    <div class="progress-fill" style="width: 76%">3.8/5</div>
                </div>
            </div>
        </div>

        <div class="comments-section">
            <h3 class="section-title" style="margin-bottom: 16px;">Commentaires récents</h3>

            <div class="comment-card">
                <div class="comment-text">
                    Excellent cours ! Les TP sont très bien structurés et permettent de bien comprendre les concepts.
                </div>
                <div class="comment-meta">Il y a 2 jours</div>
            </div>

            <div class="comment-card">
                <div class="comment-text">
                    Le rythme est soutenu mais les explications sont claires. Peut-être plus d'exercices pratiques seraient bienvenus.
                </div>
                <div class="comment-meta">Il y a 5 jours</div>
            </div>

            <div class="comment-card">
                <div class="comment-text">
                    Très bon module dans l'ensemble. J'aurais aimé plus de temps pour les projets.
                </div>
                <div class="comment-meta">Il y a 1 semaine</div>
            </div>
        </div>
    </div>
</div>
</body>
</html>