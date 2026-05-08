<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Liste des Clients</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body>
            <div class="container mt-5">
                <h1>👥 Liste des Clients</h1>
                <a href="/forage-eau/clients/nouveau" class="btn btn-success mb-3">+ Nouveau Client</a>

                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>Nom</th>
                            <th>Adresse</th>
                            <th>Contact</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${clients}" var="client">
                            <tr>
                                <td><strong>${client.nom}</strong></td>
                                <td>${client.adresse}</td>
                                <td>${client.contact}</td>
                                <td>
                                    <a href="/forage-eau/clients/${client.id}" class="btn btn-sm btn-primary">Voir</a>
                                    <form action="/forage-eau/clients/${client.id}/delete" method="post"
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