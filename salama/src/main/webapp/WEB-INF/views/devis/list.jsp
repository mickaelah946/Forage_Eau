<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Liste des Devis</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                .container-main {
                    margin-top: 30px;
                    margin-bottom: 30px;
                }

                .btn-group-action {
                    gap: 5px;
                }

                .no-data {
                    text-align: center;
                    padding: 40px;
                    color: #666;
                }

                .table-responsive {
                    border-radius: 8px;
                    overflow: hidden;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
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

            <div class="container container-main">
                <h1 class="mb-4">
                    <span>📊 Liste des Devis</span>
                </h1>

                <a href="/forage-eau/devis/nouveau" class="btn btn-primary btn-lg mb-4">
                    <span>➕ Nouveau Devis</span>
                </a>

                <c:choose>
                    <c:when test="${not empty devis}">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-dark">
                                    <tr>
                                        <th>Référence</th>
                                        <th>Date</th>
                                        <th>Client</th>
                                        <th>Demande (Lieu)</th>
                                        <th>Détail</th>
                                        <th>Montant Total</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="d" items="${devis}">
                                        <tr>
                                            <td>
                                                <strong>${d.reference}</strong>
                                            </td>
                                            <td>${d.dateDevis}</td>
                                            <td>${d.client.nom}</td>
                                            <td>${d.demande.reference} - ${d.demande.lieu}</td>
                                            <td>${d.detail}</td>
                                            <td>
                                                <c:set var="total" value="0" />
                                                <c:forEach var="detail" items="${d.details}">
                                                    <c:set var="total" value="${total + detail.montant}" />
                                                </c:forEach>
                                                <strong>${total} Ar</strong>
                                            </td>
                                            <td>
                                                <div class="btn-group btn-group-action" role="group">
                                                    <a href="/forage-eau/devis/${d.id}" class="btn btn-info btn-sm">
                                                        👁️ Voir
                                                    </a>
                                                    <a href="/forage-eau/devis/${d.id}/edit"
                                                        class="btn btn-warning btn-sm">
                                                        ✏️ Modifier
                                                    </a>
                                                    <form action="/forage-eau/devis/${d.id}/delete" method="POST"
                                                        style="display:inline;">
                                                        <button type="submit" class="btn btn-danger btn-sm"
                                                            onclick="return confirm('Êtes-vous sûr?')">
                                                            🗑️ Supprimer
                                                        </button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="alert alert-info no-data">
                            <h5>Aucun devis pour le moment</h5>
                            <p>Créez votre premier devis en cliquant sur le bouton "Nouveau Devis"</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <footer class="bg-dark text-white text-center py-3 mt-5">
                <p>&copy; 2026 Forage Eau - Tous droits réservés</p>
            </footer>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>