<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">

<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Saisir une note - UPHF</title>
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

		.note-input-wrapper {
			position: relative;
		}

		.note-input-wrapper input {
			padding-right: 50px;
		}

		.note-suffix {
			position: absolute;
			right: 12px;
			top: 50%;
			transform: translateY(-50%);
			color: #6b7280;
			font-size: 14px;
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
			<a href="${pageContext.request.contextPath}/admin/inscrire_etudiant" class="nav-item">
				Ãtudiants
			</a>
			<a href="${pageContext.request.contextPath}/admin/saisir_note" class="nav-item active">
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
				<span>Saisir une note</span>
			</div>
			<h1>Saisir une note</h1>
		</div>

		<div class="form-card">
			<div class="alert alert-success" style="display: none;" id="successAlert">
				Note enregistrÃ©e avec succÃ¨s !
			</div>

			<div class="alert alert-error" style="display: none;" id="errorAlert">
				Erreur lors de l'enregistrement. Cette note existe peut-Ãªtre dÃ©jÃ .
			</div>

			<form action="admin" method="POST">
				<input type="hidden" name="action" value="saisir_note">

				<div class="form-group">
					<label>Ãtudiant <span>*</span></label>
					<select name="etudiant_id" required id="etudiantSelect">
						<option value="">SÃ©lectionner un Ã©tudiant...</option>
						<option value="1">Dupont Jean (INE: 12345678901) - Informatique L3</option>
						<option value="2">Martin Marie (INE: 12345678902) - MathÃ©matiques L2</option>
						<option value="3">Bernard Pierre (INE: 12345678903) - Informatique L1</option>
						<option value="4">Petit Sophie (INE: 12345678904) - Physique L3</option>
					</select>
					<p class="form-help">Rechercher par nom ou numÃ©ro INE</p>
				</div>

				<div class="form-group">
					<label>Module <span>*</span></label>
					<select name="module_id" required id="moduleSelect">
						<option value="">SÃ©lectionner un module...</option>
						<optgroup label="Semestre 1">
							<option value="1">INFO101 - Algorithmique</option>
							<option value="2">MATH101 - MathÃ©matiques</option>
						</optgroup>
						<optgroup label="Semestre 2">
							<option value="3">INFO201 - Programmation Java</option>
							<option value="4">INFO202 - Base de donnÃ©es</option>
						</optgroup>
						<optgroup label="Semestre 3">
							<option value="5">INFO301 - DÃ©veloppement Web</option>
							<option value="6">INFO302 - SystÃ¨mes</option>
						</optgroup>
					</select>
				</div>

				<div class="form-group">
					<label>Note <span>*</span></label>
					<div class="note-input-wrapper">
						<input type="number" name="valeur" required min="0" max="20" step="0.01" placeholder="14.5"
							id="noteInput">
						<span class="note-suffix">/ 20</span>
					</div>
					<p class="form-help">Note sur 20 (ex: 14.5)</p>
				</div>

				<div class="form-group">
					<label>Date de l'Ã©valuation</label>
					<input type="date" name="date_saisie" value="2026-01-20">
				</div>

				<div class="form-actions">
					<button type="submit" class="btn btn-primary">
						Enregistrer la note
					</button>
					<a href="${pageContext.request.contextPath}/admin/" class="btn btn-secondary">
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

		// Validation de la note
		document.getElementById('noteInput').addEventListener('input', function (e) {
			const value = parseFloat(e.target.value);
			if (value > 20) {
				e.target.value = 20;
			}
			if (value < 0) {
				e.target.value = 0;
			}
		});
	</script>
</body>

</html>