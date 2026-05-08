<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Détails du Client</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body>
            <div class="container mt-5">
                <h1>👤 Détails du Client</h1>

                <div class="card mb-4">
                    <div class="card-header bg-dark text-white">
                        <h5>Informations</h5>
                    </div>
                    <div class="card-body">
                        <p><strong>Nom :</strong> ${client.nom}</p>
                        <p><strong>Adresse :</strong> ${client.adresse}</p>
                        <p><strong>Contact :</strong> ${client.contact}</p>
                    </div>
                </div>

                <h5>Demandes associées</h5>
                <ul>
                    <c:forEach items="${client.demandes}" var="demande">
                        <li><a href="/forage-eau/demandes/${demande.id}">${demande.reference}</a></li>
                    </c:forEach>
                </ul>

                <a href="/forage-eau/clients" class="btn btn-secondary">Retour</a>
            </div>
        </body>

        </html>