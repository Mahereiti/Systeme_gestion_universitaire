<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - UPHF</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, system-ui, sans-serif;
            background: #ffffff;
            min-height: 100vh;
            display: flex;
        }

        .login-container {
            display: flex;
            width: 100%;
            min-height: 100vh;
        }

        .login-left {
            flex: 1;
            background: linear-gradient(135deg, #0ea5e9 0%, #2563eb 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px;
        }

        .left-content {
            max-width: 480px;
            color: white;
        }

        .logo-section {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 48px;
        }

        .logo-icon {
            width: 48px;
            height: 48px;
            background: white;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 700;
            color: #0ea5e9;
        }

        .logo-text {
            font-size: 24px;
            font-weight: 700;
        }

        .left-content h1 {
            font-size: 48px;
            font-weight: 700;
            line-height: 1.1;
            margin-bottom: 24px;
        }

        .left-content p {
            font-size: 18px;
            line-height: 1.6;
            opacity: 0.95;
        }

        .login-right {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px;
            background: #fafafa;
        }

        .form-container {
            width: 100%;
            max-width: 420px;
        }

        .form-header {
            margin-bottom: 40px;
        }

        .form-header h2 {
            font-size: 28px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .form-header p {
            color: #64748b;
            font-size: 15px;
        }

        .error-box {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            padding: 14px 16px;
            border-radius: 8px;
            margin-bottom: 24px;
            font-size: 14px;
            display: <%= request.getParameter("error") != null ? "block" : "none" %>;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 500;
            color: #1e293b;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 15px;
            font-family: inherit;
            transition: all 0.2s;
            background: white;
        }

        .form-group input:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }

        .btn-submit {
            width: 100%;
            padding: 14px;
            background: #0ea5e9;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s;
            margin-top: 8px;
        }

        .btn-submit:hover {
            background: #0284c7;
        }

        @media (max-width: 1024px) {
            .login-left {
                display: none;
            }
            .login-right {
                background: white;
            }
        }
    </style>
</head>
<body>
<div class="login-container">
    <div class="login-left">
        <div class="left-content">
            <div class="logo-section">
                <div class="logo-icon">U</div>
                <span class="logo-text">UPHF</span>
            </div>
            <h1>Gestion des notes et évaluations</h1>
            <p>Plateforme centralisée pour le suivi académique des étudiants, enseignants et administrateurs.</p>
        </div>
    </div>

    <div class="login-right">
        <div class="form-container">
            <div class="form-header">
                <h2>Connexion</h2>
                <p>Accédez à votre espace</p>
            </div>

            <div class="error-box">
                Identifiants incorrects. Veuillez réessayer.
            </div>

            <form action="connexion" method="POST">
                <input type="hidden" name="action" value="login">

                <div class="form-group">
                    <label for="login">Identifiant</label>
                    <input type="text" id="login" name="login"
                           placeholder="prenom.nom" required>
                </div>

                <div class="form-group">
                    <label for="password">Mot de passe</label>
                    <input type="password" id="password" name="password"
                           placeholder="Votre mot de passe" required>
                </div>
                <% if (request.getAttribute("msgErreur")!=null) {%>
					<%= request.getAttribute("msgErreur") %>
				<%} %>
				<br>
                <button type="submit" class="btn-submit">
                    Se connecter
                </button>
            </form>
        </div>
    </div>
</div>
</body>
</html>