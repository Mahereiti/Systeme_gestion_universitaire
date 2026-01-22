<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Administration</title>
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

        .nav-icon {
            width: 20px;
            text-align: center;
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

        /* MAIN CONTENT */
        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 24px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: 700;
            color: #0f172a;
        }

        .header-actions {
            display: flex;
            gap: 12px;
        }

        .btn {
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.15s;
            border: none;
        }

        .btn-primary {
            background: #0ea5e9;
            color: white;
        }

        .btn-primary:hover {
            background: #0284c7;
        }

        /* STATS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            transition: all 0.2s;
        }

        .stat-card:hover {
            border-color: #d1d5db;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
        }

        .stat-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
        }

        .stat-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
        }

        .stat-badge {
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            background: #dcfce7;
            color: #16a34a;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #111827;
        }

        /* ACTIONS */
        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 16px;
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 24px;
        }

        .action-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            text-decoration: none;
            transition: all 0.2s;
            display: block;
        }

        .action-card:hover {
            border-color: #0ea5e9;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.1);
        }

        .action-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }

        .action-icon {
            width: 40px;
            height: 40px;
            background: #eff6ff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .action-title {
            font-size: 15px;
            font-weight: 600;
            color: #111827;
            margin-bottom: 4px;
        }

        .action-desc {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.5;
        }

        /* TABLE */
        .table-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
        }

        .table-header {
            padding: 16px 20px;
            border-bottom: 1px solid #f3f4f6;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 15px;
            font-weight: 600;
            color: #111827;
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
            letter-spacing: 0.5px;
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

        .badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
        }

        .badge.active {
            background: #dcfce7;
            color: #16a34a;
        }

        @media (max-width: 1200px) {
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .actions-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                display: none;
            }

            .main-content {
                margin-left: 0;
            }

            .stats-grid,
            .actions-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
	<div class="sidebar">
	    <div class="sidebar-header">
	        <div class="logo">
	            <div class="logo-icon">U</div>
	            <span class="logo-text">UPHF</span>
	        </div>
	    </div>
	
	    <div class="nav-section">
	        <div class="nav-label">Principal</div>
	        <a href="#" class="nav-item active">
	            Dashboard
	        </a>
	
	        <div class="nav-label">Gestion</div>
	        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item">
	            Ãtudiants
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item">
	            Notes
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/modules" class="nav-item">
	            Modules
	        </a>
	        <a href="${pageContext.request.contextPath}/admin/statistiques" class="nav-item">
	            Statistiques
	        </a>
	
	        <div class="nav-label">ParamÃ¨tres</div>
	        <a href="${pageContext.request.contextPath}/admin/logout" class="nav-item">
	            DÃ©connexion
	        </a>
	    </div>
	
	    <div class="sidebar-footer">
	        <div class="user-card">
	            <div class="user-avatar">AD</div>
	            <div class="user-info">
	                <h4>Admin UPHF</h4>
	                <p>Administrateur</p>
	            </div>
	        </div>
	    </div>
	</div>
	
	<div class="main-content">
	    <div class="header">
	        <div>
	            <h1>Dashboard</h1>
	        </div>
	        <div class="header-actions">
	            <button class="btn btn-primary">+ Nouvelle action</button>
	        </div>
	    </div>
	
	    <div class="stats-grid">
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Ãtudiants</span>
	                <span class="stat-badge">+12%</span>
	            </div>
	            <div class="stat-value">2,468</div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Enseignants</span>
	                <span class="stat-badge">+3%</span>
	            </div>
	            <div class="stat-value">245</div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Modules</span>
	                <span class="stat-badge">+8%</span>
	            </div>
	            <div class="stat-value">128</div>
	        </div>
	
	        <div class="stat-card">
	            <div class="stat-header">
	                <span class="stat-label">Notes saisies</span>
	                <span class="stat-badge">+15%</span>
	            </div>
	            <div class="stat-value">8,542</div>
	        </div>
	    </div>
	
	    <h2 class="section-title">Actions rapides</h2>
	    <div class="actions-grid">
	        <a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð¤</div>
	            </div>
	            <div class="action-title">Inscrire un Ã©tudiant</div>
	            <p class="action-desc">Créer un nouveau profil Ã©tudiant et l'assigner Ã  une spÃ©cialitÃ©</p>
	        </a>
	
	        <a href="${pageContext.request.contextPath}/admin/saisir_note" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð</div>
	            </div>
	            <div class="action-title">Saisir une note</div>
	            <p class="action-desc">Enregistrer les résultats d'un Ã©tudiant pour un module</p>
	        </a>
	
	        <a href="${pageContext.request.contextPath}/admin/liste_etudiants" class="action-card">
	            <div class="action-header">
	                <div class="action-icon">ð</div>
	            </div>
	            <div class="action-title">Liste des Ã©tudiants</div>
	            <p class="action-desc">Consulter et gÃ©rer tous les Ã©tudiants inscrits</p>
	        </a>
	    </div>
	
	    <div class="table-card">
	        <div class="table-header">
	            <h3 class="table-title">DerniÃ¨res inscriptions</h3>
	            <button class="btn btn-primary">Voir tout</button>
	        </div>
	        <table>
	            <thead>
	            <tr>
	                <th>Nom</th>
	                <th>Email</th>
	                <th>SpÃ©cialitÃ©</th>
	                <th>Statut</th>
	                <th>Date</th>
	            </tr>
	            </thead>
	            <tbody>
	            <tr>
	                <td>Jean Dupont</td>
	                <td>jean.dupont@uphf.fr</td>
	                <td>Informatique L3</td>
	                <td><span class="badge active">Actif</span></td>
	                <td>15/01/2026</td>
	            </tr>
	            <tr>
	                <td>Marie Martin</td>
	                <td>marie.martin@uphf.fr</td>
	                <td>MathÃ©matiques L2</td>
	                <td><span class="badge active">Actif</span></td>
	                <td>14/01/2026</td>
	            </tr>
	            <tr>
	                <td>Pierre Bernard</td>
	                <td>pierre.bernard@uphf.fr</td>
	                <td>Informatique L1</td>
	                <td><span class="badge active">Actif</span></td>
	                <td>13/01/2026</td>
	            </tr>
	            </tbody>
	        </table>
	    </div>
	</div>
	</body>
</html>