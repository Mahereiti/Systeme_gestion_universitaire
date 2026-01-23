<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="javabeans.Module" %>
<%@ page import="javabeans.Note" %>
<%@ page import="javabeans.Admin" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des notes - UPHF Admin</title>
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
        }

        .filter-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            align-items: end;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .filter-group label {
            font-weight: 600;
            font-size: 13px;
            color: #374151;
        }

        .filter-group select,
        .filter-group input {
            padding: 8px 12px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 14px;
            font-family: inherit;
        }

        .filter-group select:focus,
        .filter-group input:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14,165,233,.1);
        }

        .btn-filter {
            padding: 8px 20px;
            background: #0ea5e9;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-filter:hover {
            background: #0284c7;
        }

        .stats-bar {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 24px;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #0ea5e9;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 12px;
            color: #6b7280;
            text-transform: uppercase;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-title {
            font-size: 16px;
            font-weight: 600;
            color: #111827;
        }

        .count-badge {
            background: #f1f5f9;
            color: #475569;
            padding: 4px 12px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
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

        .note-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 56px;
            padding: 6px 10px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13px;
        }

        .note-excellent { background: #dcfce7; color: #16a34a; }
        .note-good { background: #dbeafe; color: #0284c7; }
        .note-average { background: #fef3c7; color: #ca8a04; }
        .note-bad { background: #fee2e2; color: #dc2626; }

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

        @media (max-width: 1024px) {
            .filter-grid {
                grid-template-columns: 1fr;
            }

            .stats-bar {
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

    ArrayList<Module> modules = (ArrayList<Module>) request.getAttribute("modules");
    if (modules == null) {
        modules = new ArrayList<Module>();
    }

    ArrayList<Note> listeNotes = (ArrayList<Note>) request.getAttribute("listeNotes");
    if (listeNotes == null) {
        listeNotes = new ArrayList<Note>();
    }

    Double moyenne = (Double) request.getAttribute("moyenne");
    Integer total = (Integer) request.getAttribute("total");
    Integer valides = (Integer) request.getAttribute("valides");
    Double tauxReussite = (Double) request.getAttribute("tauxReussite");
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
        <a href="<%= request.getContextPath() %>/admin/liste_etudiants" class="nav-item">Liste étudiants</a>
        <a href="<%= request.getContextPath() %>/admin/liste_notes" class="nav-item active">Liste notes</a>
        <a href="<%= request.getContextPath() %>/admin/gestion_evaluations" class="nav-item">Gestion évaluations</a>
        <a href="<%= request.getContextPath() %>/admin/logout" class="nav-item">Déconnexion</a>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Liste des notes</h1>
        <p>Consulter toutes les notes avec filtres avancés</p>
    </div>

    <div class="filter-bar">
        <form action="<%= request.getContextPath() %>/admin/liste_notes" method="get">
            <div class="filter-grid">
                <div class="filter-group">
                    <label>Module</label>
                    <select name="module">
                        <option value="">Tous les modules</option>
                        <% for (Module mod : modules) { %>
                        <option value="<%= mod.getIdMod() %>" <%= String.valueOf(mod.getIdMod()).equals(request.getParameter("module")) ? "selected" : "" %>>
                            <%= mod.getCodeMod() %> - <%= mod.getNomMod() %>
                        </option>
                        <% } %>
                    </select>
                </div>

                <div class="filter-group">
                    <label>Semestre</label>
                    <select name="semestre">
                        <option value="">Tous les semestres</option>
                        <option value="S1" <%= "S1".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 1</option>
                        <option value="S2" <%= "S2".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 2</option>
                        <option value="S3" <%= "S3".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 3</option>
                        <option value="S4" <%= "S4".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 4</option>
                        <option value="S5" <%= "S5".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 5</option>
                        <option value="S6" <%= "S6".equals(request.getParameter("semestre")) ? "selected" : "" %>>Semestre 6</option>
                    </select>
                </div>

                <div class="filter-group">
                    <label>Note minimale</label>
                    <input type="number" name="note_min" step="0.01" min="0" max="20"
                           placeholder="Ex: 10"
                           value="<%= request.getParameter("note_min") != null ? request.getParameter("note_min") : "" %>">
                </div>
            </div>

            <div style="margin-top: 16px; text-align: right;">
                <button type="submit" class="btn-filter">🔍 Filtrer</button>
            </div>
        </form>
    </div>

    <% if (listeNotes.size() > 0) { %>
    <div class="stats-bar">
        <div class="stat-item">
            <div class="stat-value"><%= moyenne != null ? String.format("%.2f", moyenne) : "—" %></div>
            <div class="stat-label">Moyenne générale</div>
        </div>
        <div class="stat-item">
            <div class="stat-value"><%= total != null ? total : 0 %></div>
            <div class="stat-label">Total notes</div>
        </div>
        <div class="stat-item">
            <div class="stat-value"><%= valides != null ? valides : 0 %></div>
            <div class="stat-label">Notes ≥ 10</div>
        </div>
        <div class="stat-item">
            <div class="stat-value"><%= tauxReussite != null ? String.format("%.0f%%", tauxReussite) : "—" %></div>
            <div class="stat-label">Taux de réussite</div>
        </div>
    </div>
    <% } %>

    <div class="table-card">
        <div class="table-header">
            <span class="table-title">Résultats</span>
            <span class="count-badge"><%= listeNotes.size() %> note(s)</span>
        </div>
        <table>
            <thead>
            <tr>
                <th>Étudiant</th>
                <th>INE</th>
                <th>Spécialité</th>
                <th>Module</th>
                <th>Semestre</th>
                <th>Note</th>
            </tr>
            </thead>
            <tbody>
            <% if (listeNotes.size() == 0) { %>
            <tr>
                <td colspan="6" style="text-align:center; padding: 40px;">
                    <% if (request.getParameter("module") != null ||
                            request.getParameter("semestre") != null ||
                            request.getParameter("note_min") != null) { %>
                    Aucune note ne correspond aux filtres sélectionnés
                    <% } else { %>
                    Aucune note enregistrée dans le système
                    <% } %>
                </td>
            </tr>
            <% } else {
                for (Note note : listeNotes) { %>
            <tr>
                <td><%= note.getEtu().getPrenom() %> <%= note.getEtu().getNom() %></td>
                <td><%= note.getEtu().getIne() %></td>
                <td><span class="badge badge-info"><%= note.getEtu().getSpe().getNom() %></span></td>
                <td><%= note.getMod().getCodeMod() %> - <%= note.getMod().getNomMod() %></td>
                <td><%= note.getMod().getSemestre() %></td>
                <td>
                    <%
                        double valeur = note.getValeur();
                        String classe = "";
                        if (valeur >= 16) {
                            classe = "note-excellent";
                        } else if (valeur >= 14) {
                            classe = "note-good";
                        } else if (valeur >= 10) {
                            classe = "note-average";
                        } else {
                            classe = "note-bad";
                        }
                    %>
                    <span class="note-badge <%= classe %>"><%= valeur %>/20</span>
                </td>
            </tr>
            <% }
            } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>