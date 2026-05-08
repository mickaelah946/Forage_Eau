<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Détails de la Demande</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h1>🏗️ Détails de la Demande</h1>

                    <div class="card mb-4">
                        <div class="card-header bg-dark text-white">
                            <h5>Informations Principales</h5>
                        </div>
                        <div class="card-body">
                            <p><strong>Référence :</strong> ${demande.reference}</p>
                            <p><strong>Lieu :</strong> ${demande.lieu}</p>
                            <p><strong>Client :</strong> ${demande.client.nom} (${demande.client.contact})</p>
                            <p><strong>Commune :</strong> ${demande.commune.libelle}</p>
                        </div>
                    </div>

                    <div class="card mb-4">
                        <div class="card-header bg-info text-white">
                            <h5>📜 Historique des Statuts</h5>
                        </div>
                        <div class="card-body">
                            <table class="table table-sm">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Statut</th>
                                        <th>Commentaire</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${statusHistory}" var="history">
                                        <tr>
                                            <td>
                                                <fmt:formatDate value="${history.dateChangement}"
                                                    pattern="dd/MM/yyyy HH:mm" />
                                            </td>
                                            <td><span class="badge bg-primary">${history.statut.libelle}</span></td>
                                            <td>${history.commentaire}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="card mb-4">
                        <div class="card-header bg-success text-white">
                            <h5>🔄 Changer le Statut</h5>
                        </div>
                        <div class="card-body">
                            <form action="/forage-eau/demandes/${demande.id}/change-status" method="post"
                                class="col-md-6">
                                <div class="mb-3">
                                    <label for="statutId" class="form-label">Nouveau Statut</label>
                                    <select class="form-control" id="statutId" name="statutId" required>
                                        <option value="">-- Sélectionner un statut --</option>
                                        <c:forEach items="${statuts}" var="statut">
                                            <option value="${statut.id}">${statut.libelle}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label for="commentaire" class="form-label">Commentaire</label>
                                    <textarea class="form-control" id="commentaire" name="commentaire" rows="3"
                                        required></textarea>
                                </div>

                                <button type="submit" class="btn btn-success">Mettre à jour</button>
                            </form>
                        </div>
                    </div>

                    <a href="/forage-eau/demandes" class="btn btn-secondary">Retour</a>
                </div>
            </body>

            </html>