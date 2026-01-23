<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Etudiant" %>
<%@ page import="javabeans.Specialite" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des étudiants - UPHF Admin</title>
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

        .sidebar {
            width: 260px;
            background: #ffffff;
            border-right: 1px solid #e5e7eb;
            padding: 24px 0;
            position: fixed;
            height: 100vh;
        }

        .logo {
            padding: 0 24px 24px;
            border-bottom: 1px solid #f1f5f9;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo-icon {
            width: 38px;
            height: 38px;
            background: #0ea5e9;
            border-radius: 10px;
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
        }

        .nav-section {
            padding: 20px 16px;
        }

        .nav-item {
            display: block;
            padding: 10px 14px;
            margin-bottom: 6px;
            border-radius: 6px;
            color: #475569;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }

        .nav-item:hover {
            background: #f1f5f9;
        }

        .nav-item.active {
            background: #e0f2fe;
            color: #0284c7;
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
            font-size: 14px;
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
            min-width: 200px;
        }

        .table-card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
        }

        .table-header {
            padding: 20px;
            border-bottom: 1px solid #f3f4f6;
        }

        .table-title {
            font-size: 16px;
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
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-info {
            background: #dbeafe;
            color: #0284c7;
        }

        .count-badge {
            background: #f1f5f9;
            color: #475569;
            padding: 4px 12px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            margin-left: 8px;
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

    ArrayList<Etudiant> listeEtu = (ArrayList<Etudiant>) request.getAttribute("listeEtu");
    if (listeEtu == null) {
        listeEtu = new ArrayList<Etudiant>();
    }

    ArrayList<Specialite> specialites = (ArrayList<Specialite>) request.getAttribute("specialites");
    if (specialites == null) {
        specialites = new ArrayList<Specialite>();
    }
%>

<div class="sidebar">
    <div class="logo">
        <div class="logo-icon">U</div>
        <span class="logo-text">UPHF Admin</span>
    </div>

    <div class="nav-section">
        <a href="<%= request.getContextPath() %>/admin" class="nav-item">Dashboard</a>
        <a href="<%= request.getContextPath() %>/admin/inscrire_etudiant" class="nav-item">Inscrire étudiant</a>
        <a href="<%= request.getContextPath() %>/admin/saisir_note" class="nav-item">Saisir note</a>
        <a href="<%= request.getContextPath() %>/admin/liste_etudiants" class="nav-item active">Liste étudiants</a>
        <a href="<%= request.getContextPath() %>/admin/modules" class="nav-item">Modules</a>
        <a href="<%= request.getContextPath() %>/admin/gestion_evaluations" class="nav-item">Gestion évaluations</a>
        <a href="<%= request.getContextPath() %>/admin/logout" class="nav-item">Déconnexion</a>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Liste des étudiants</h1>
        <p>Consulter tous les étudiants inscrits</p>
    </div>

    <div class="filter-bar">
        <label>Filtrer par spécialité:</label>
        <form action="<%= request.getContextPath() %>/admin/liste_etudiants" method="get">
            <select name="specialite" onchange="this.form.submit()">
                <option value="">Toutes les spécialités</option>
                <% for (Specialite spe : specialites) { %>
                <option value="<%= spe.getIdSpe() %>" <%= String.valueOf(spe.getIdSpe()).equals(request.getParameter("specialite")) ? "selected" : "" %>>
                    <%= spe.getNom() %>
                </option>
                <% } %>
            </select>
        </form>
    </div>

    <div class="table-card">
        <div class="table-header">
            <span class="table-title">Étudiants inscrits</span>
            <span class="count-badge"><%= listeEtu.size() %> étudiant(s)</span>
        </div>
        <table>
            <thead>
            <tr>
                <th>Nom</th>
                <th>Prénom</th>
                <th>INE</th>
                <th>Spécialité</th>
            </tr>
            </thead>
            <tbody>
            <% if (listeEtu.size() == 0) { %>
            <tr>
                <td colspan="4" style="text-align:center; padding: 40px;">Aucun étudiant trouvé</td>
            </tr>
            <% } else {
                for (Etudiant etu : listeEtu) { %>
            <tr>
                <td><%= etu.getNom() %></td>
                <td><%= etu.getPrenom() %></td>
                <td><%= etu.getIne() %></td>
                <td><span class="badge badge-info"><%= etu.getSpe().getNom() %></span></td>
            </tr>
            <% }
            } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>