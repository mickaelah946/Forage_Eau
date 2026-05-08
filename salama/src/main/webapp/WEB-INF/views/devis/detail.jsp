<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Détails Devis - ${devis.reference}</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                .detail-container {
                    max-width: 900px;
                    margin: 30px auto;
                    padding: 30px;
                    background-color: #f8f9fa;
                    border-radius: 8px;
                    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
                }

                .header-section {
                    background-color: white;
                    padding: 20px;
                    border-radius: 5px;
                    margin-bottom: 20px;
                    border-left: 5px solid #007bff;
                }

                .info-row {
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 20px;
                    margin-bottom: 15px;
                }

                .info-item {
                    padding: 10px 0;
                    border-bottom: 1px solid #e0e0e0;
                }

                .info-item label {
                    font-weight: bold;
                    color: #333;
                    display: block;
                }

                .info-item span {
                    color: #666;
                    display: block;
                    margin-top: 5px;
                }

                .details-table {
                    background-color: white;
                    border-radius: 5px;
                    overflow: hidden;
                    margin-top: 20px;
                }

                .total-row {
                    background-color: #e7f3ff;
                    padding: 15px;
                    text-align: right;
                    font-size: 18px;
                    font-weight: bold;
                    border-radius: 5px;
                    margin-top: 15px;
                }

                .action-buttons {
                    margin-top: 20px;
                    display: flex;
                    gap: 10px;
                }
            </style>
        </head>

        <body>
            <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                <div class="container-fluid">
                    <a class="navbar-brand" href="/forage-eau">Forage Eau</a>
                    <div class="navbar-nav ms-auto">
                        <a class="nav-link" href="/forage-eau">Accueil</a>
                        <a class="nav-link" href="/forage-eau/demandes">Demandes</a>
                        <a class="nav-link active" href="/forage-eau/devis">Devis</a>
                        <a class="nav-link" href="/forage-eau/clients">Clients</a>
                    </div>
                </div>
            </nav>

            <div class="detail-container">
                <h1 class="mb-4">📄 Détails Devis: <strong>${devis.reference}</strong></h1>

                <!-- Header Info -->
                <div class="header-section">
                    <div class="info-row">
                        <div class="info-item">
                            <label>Client</label>
                            <span>${devis.client.nom}</span>
                        </div>
                        <div class="info-item">
                            <label>Demande</label>
                            <span>${devis.demande.reference} - ${devis.demande.lieu}</span>
                        </div>
                    </div>
                    <div class="info-row">
                        <div class="info-item">
                            <label>Date du Devis</label>
                            <span>${devis.dateDevis}</span>
                        </div>
                        <div class="info-item">
                            <label>Détail</label>
                            <span>${devis.detail}</span>
                        </div>
                    </div>
                </div>

                <!-- Details Table -->
                <h3>Détails du Devis</h3>
                <c:choose>
                    <c:when test="${not empty details}">
                        <div class="table-responsive details-table">
                            <table class="table table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Désignation</th>
                                        <th class="text-right">Quantité</th>
                                        <th class="text-right">Prix Unitaire</th>
                                        <th class="text-right">Montant</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:set var="totalMontant" value="0" />
                                    <c:forEach var="detail" items="${details}">
                                        <tr>
                                            <td>${detail.designation}</td>
                                            <td class="text-right">${detail.quantite}</td>
                                            <td class="text-right">${detail.prixUnitaire}</td>
                                            <td class="text-right">
                                                <strong>${detail.montant}</strong>
                                            </td>
                                        </tr>
                                        <c:set var="totalMontant" value="${totalMontant + detail.montant}" />
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <div class="total-row">
                            Montant Total: <strong>${totalMontant} Ar</strong>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info">
                            Aucun détail pour ce devis
                        </div>
                    </c:otherwise>
                </c:choose>

                <!-- Action Buttons -->
                <div class="action-buttons">
                    <a href="/forage-eau/devis/${devis.id}/edit" class="btn btn-warning btn-lg">
                        ✏️ Modifier
                    </a>
                    <form action="/forage-eau/devis/${devis.id}/delete" method="POST" style="display:inline;">
                        <button type="submit" class="btn btn-danger btn-lg" onclick="return confirm('Êtes-vous sûr?')">
                            🗑️ Supprimer
                        </button>
                    </form>
                    <a href="/forage-eau/devis" class="btn btn-secondary btn-lg">
                        ⬅️ Retour à la liste
                    </a>
                </div>
            </div>

            <footer class="bg-dark text-white text-center py-3 mt-5">
                <p>&copy; 2026 Forage Eau - Tous droits réservés</p>
            </footer>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>