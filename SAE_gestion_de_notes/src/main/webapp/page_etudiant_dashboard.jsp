<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- Sécurité : accès étudiant uniquement -->
<c:if test="${empty sessionScope.user or sessionScope.user.role ne 'Etudiant'}">
    <c:redirect url="${pageContext.request.contextPath}/login" />
</c:if>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Espace Étudiant - UPHF</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- CSS inchangé -->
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
        <a href="${pageContext.request.contextPath}/etudiant/dashboard" class="nav-item active">
            <span class="nav-icon">▦</span> Accueil
        </a>
        <a href="${pageContext.request.contextPath}/etudiant/notes" class="nav-item">
            <span class="nav-icon">📄</span> Mes Notes
        </a>
        <a href="${pageContext.request.contextPath}/etudiant/evaluer" class="nav-item">
            <span class="nav-icon">⭐</span> Évaluer
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="nav-item">
            <span class="nav-icon">⎋</span> Déconnexion
        </a>
    </div>

    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar">
                ${sessionScope.user.prenom.substring(0,1)}${sessionScope.user.nom.substring(0,1)}
            </div>
            <div class="user-info">
                <h4>${sessionScope.user.prenom} ${sessionScope.user.nom}</h4>
                <p>Étudiant</p>
            </div>
        </div>
    </div>
</div>

<div class="main-content">
    <div class="header">
        <h1>Bonjour ${sessionScope.user.prenom}</h1>
        <p>${etudiant.specialite.nom} – INE : ${etudiant.ine}</p>
    </div>

    <div class="top-grid">
        <div class="moyenne-card">
            <div class="moyenne-value">
                <fmt:formatNumber value="${moyenneGenerale}" minFractionDigits="2" maxFractionDigits="2" />
            </div>
            <div class="moyenne-label">Moyenne générale</div>
        </div>

        <div class="stats-grid">
            <div class="stat-item">
                <div class="stat-value">${nbModules}</div>
                <div class="stat-label">Modules</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">${nbModulesValides}</div>
                <div class="stat-label">Validés</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">${rang}/${totalEtudiants}</div>
                <div class="stat-label">Classement</div>
            </div>
            <div class="stat-item">
                <div class="stat-value">N/A</div>
                <div class="stat-label">Absences</div>
            </div>
        </div>
    </div>

    <div class="actions-grid">
        <a href="${pageContext.request.contextPath}/etudiant/notes" class="action-card">
            <div class="action-icon">📄</div>
            <div class="action-content">
                <h3>Consulter mes notes</h3>
                <p>Voir tous vos résultats par semestre</p>
            </div>
        </a>

        <a href="${pageContext.request.contextPath}/etudiant/evaluer" class="action-card">
            <div class="action-icon">⭐</div>
            <div class="action-content">
                <h3>Évaluer un module</h3>
                <p>Donnez votre avis sur vos cours</p>
            </div>
        </a>
    </div>

    <div class="table-card">
        <div class="table-header">
            <h3 class="table-title">Relevé de notes</h3>

            <form method="get" action="${pageContext.request.contextPath}/etudiant/dashboard">
                <select name="semestre" class="filter-select" onchange="this.form.submit()">
                    <option value="S1" <c:if test="${semestre eq 'S1'}">selected</c:if>>Semestre 1</option>
                    <option value="S2" <c:if test="${semestre eq 'S2'}">selected</c:if>>Semestre 2</option>
                    <option value="S3" <c:if test="${semestre eq 'S3'}">selected</c:if>>Semestre 3</option>
                </select>
            </form>
        </div>

        <table>
            <thead>
            <tr>
                <th>Module</th>
                <th>Code</th>
                <th>Semestre</th>
                <th>Note</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${notesList}" var="note">
                <tr>
                    <td>${note.module.nom}</td>
                    <td>CODE-${note.module.id}</td>
                    <td>${note.module.semestre}</td>
                    <td>
                        <c:choose>
                            <c:when test="${note.valeur >= 16}">
                                <span class="note-badge note-excellent">${note.valeur}</span>
                            </c:when>
                            <c:when test="${note.valeur >= 14}">
                                <span class="note-badge note-good">${note.valeur}</span>
                            </c:when>
                            <c:when test="${note.valeur >= 10}">
                                <span class="note-badge note-average">${note.valeur}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="note-badge note-bad">${note.valeur}</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty notesList}">
                <tr>
                    <td colspan="4" style="text-align:center;">
                        Aucune note disponible pour ce semestre.
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
