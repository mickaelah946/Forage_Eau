<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Liste des Demandes</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <style>
                    .container-main {
                        margin-top: 30px;
                        margin-bottom: 30px;
                    }

                    .table-responsive {
                        border-radius: 8px;
                        overflow: hidden;
                        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                    }

                    .badge-custom {
                        padding: 8px 12px;
                        font-size: 0.85rem;
                    }
                </style>
            </head>

            <body>
                <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
                    <div class="container-fluid">
                        <a class="navbar-brand" href="/forage-eau">Forage Eau</a>
                        <div class="navbar-nav ms-auto">
                            <a class="nav-link" href="/forage-eau">Accueil</a>
                            <a class="nav-link active" href="/forage-eau/demandes">Demandes</a>
                            <a class="nav-link" href="/forage-eau/devis">Devis</a>
                            <a class="nav-link" href="/forage-eau/clients">Clients</a>
                        </div>
                    </div>
                </nav>

                <div class="container container-main">
                    <h1 class="mb-4">📋 Liste des Demandes</h1>
                    <a href="/forage-eau/demandes/nouveau" class="btn btn-success btn-lg mb-4">➕ Nouvelle Demande</a>

                    <c:choose>
                        <c:when test="${not empty demandes}">
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Référence</th>
                                            <th>Lieu</th>
                                            <th>Client</th>
                                            <th>Commune</th>
                                            <th>Statut Actuel</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${demandes}" var="demande">
                                            <tr>
                                                <td><strong>${demande.reference}</strong></td>
                                                <td>${demande.lieu}</td>
                                                <td>${demande.client.nom}</td>
                                                <td>${demande.commune.libelle}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty demande.currentStatut}">
                                                            <span
                                                                class="badge bg-info badge-custom">${demande.currentStatut.libelle}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-secondary badge-custom">Aucun</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <a href="/forage-eau/demandes/${demande.id}"
                                                        class="btn btn-sm btn-primary">👁️ Voir</a>
                                                    <a href="/forage-eau/demandes/${demande.id}/edit"
                                                        class="btn btn-sm btn-warning">✏️ Modifier</a>
                                                    <form action="/forage-eau/demandes/${demande.id}/delete"
                                                        method="post" style="display:inline;"
                                                        onsubmit="return confirm('Êtes-vous sûr?')">
                                                        <button type="submit" class="btn btn-sm btn-danger">🗑️
                                                            Supprimer</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="alert alert-info" role="alert">
                                <h4 class="alert-heading">📭 Aucune demande</h4>
                                <p>Il n'y a aucune demande enregistrée. <a href="/forage-eau/demandes/nouveau">Créez une
                                        nouvelle demande</a>.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
            </body>

            </html>