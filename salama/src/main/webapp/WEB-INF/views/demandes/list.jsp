<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Liste des Demandes</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h1>📋 Liste des Demandes</h1>
                    <a href="/forage-eau/demandes/nouveau" class="btn btn-success mb-3">+ Nouvelle Demande</a>

                    <table class="table table-striped table-hover">
                        <thead class="table-dark">
                            <tr>
                                <th>Référence</th>
                                <th>Lieu</th>
                                <th>Client</th>
                                <th>Commune</th>
                                <th>Statut</th>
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
                                    <td><span class="badge bg-info">En cours</span></td>
                                    <td>
                                        <a href="/forage-eau/demandes/${demande.id}"
                                            class="btn btn-sm btn-primary">Voir</a>
                                        <form action="/forage-eau/demandes/${demande.id}/delete" method="post"
                                            style="display:inline;">
                                            <button type="submit" class="btn btn-sm btn-danger">Supprimer</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </body>

            </html>