<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscrire un étudiant - UPHF</title>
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

        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 24px;
        }

        .header {
            margin-bottom: 24px;
        }

        .breadcrumb {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 8px;
        }

        .breadcrumb a {
            color: #0ea5e9;
            text-decoration: none;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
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

        .alert-error {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }

        .form-row {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            color: #374151;
            margin-bottom: 6px;
            font-size: 14px;
        }

        .form-group label span {
            color: #dc2626;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.15s;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }

        .form-help {
            font-size: 12px;
            color: #6b7280;
            margin-top: 4px;
        }

        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 32px;
            padding-top: 24px;
            border-top: 1px solid #f3f4f6;
        }

        .btn {
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.15s;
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
        }

        .btn-secondary:hover {
            background: #e5e7eb;
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .form-row {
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
        <a href="${pageContext.request.contextPath}/admin" class="nav-item">
            Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item active">
            Étudiants
        </a>
        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item">
            Notes
        </a>
        <a href="${pageContext.request.contextPath}/admin/modules" class="nav-item">
            Modules
        </a>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/admin">Dashboard</a>
            <span>/</span>
            <span>Inscrire un étudiant</span>
        </div>
        <h1>Inscrire un étudiant</h1>
    </div>

    <div class="form-card">
        <div class="alert alert-success" style="display: none;" id="successAlert">
            Étudiant inscrit avec succès !
        </div>

        <div class="alert alert-error" style="display: none;" id="errorAlert">
            Erreur lors de l'inscription. Vérifiez les informations.
        </div>

        <form action="admin" method="POST">
            <input type="hidden" name="action" value="inscrire_etudiant">

            <div class="form-row">
                <div class="form-group">
                    <label>Nom <span>*</span></label>
                    <input type="text" name="nom" required placeholder="Dupont">
                </div>

                <div class="form-group">
                    <label>Prénom <span>*</span></label>
                    <input type="text" name="prenom" required placeholder="Jean">
                </div>
            </div>

            <div class="form-group">
                <label>Numéro INE <span>*</span></label>
                <input type="text" name="ine" required
                       pattern="[0-9]{11}"
                       maxlength="11"
                       placeholder="12345678901">
                <p class="form-help">11 chiffres - Identifiant National Étudiant</p>
            </div>

            <div class="form-group">
                <label>Adresse email <span>*</span></label>
                <input type="email" name="email" required placeholder="jean.dupont@uphf.fr">
                <p class="form-help">L'email sera utilisé pour la connexion</p>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Spécialité <span>*</span></label>
                    <select name="specialite_id" required>
                        <option value="">Sélectionner...</option>
                        <option value="1">Informatique</option>
                        <option value="2">Mathématiques</option>
                        <option value="3">Physique</option>
                        <option value="4">Chimie</option>
                        <option value="5">Biologie</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Niveau <span>*</span></label>
                    <select name="niveau" required>
                        <option value="">Sélectionner...</option>
                        <option value="L1">Licence 1</option>
                        <option value="L2">Licence 2</option>
                        <option value="L3">Licence 3</option>
                        <option value="M1">Master 1</option>
                        <option value="M2">Master 2</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Mot de passe initial <span>*</span></label>
                <input type="password" name="password" required
                       value="123"
                       minlength="3">
                <p class="form-help">L'étudiant pourra le modifier après connexion</p>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    Inscrire l'étudiant
                </button>
                <a href="${pageContext.request.contextPath}/admin" class="btn btn-secondary">
                    Annuler
                </a>
            </div>
        </form>
    </div>
</div>

<script>
    const params = new URLSearchParams(window.location.search);
    if (params.get('success') === '1') {
        document.getElementById('successAlert').style.display = 'block';
    }
    if (params.get('error') === '1') {
        document.getElementById('errorAlert').style.display = 'block';
    }
</script>
</body>
</html>