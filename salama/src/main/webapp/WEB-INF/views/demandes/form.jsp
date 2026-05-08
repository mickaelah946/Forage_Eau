<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Créer une Nouvelle Demande</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        </head>

        <body>
            <div class="container mt-5">
                <h1>🏗️ Créer une Nouvelle Demande</h1>

                <form action="/forage-eau/demandes/save" method="post" class="col-md-6">
                    <div class="mb-3">
                        <label for="reference" class="form-label">Référence</label>
                        <input type="text" class="form-control" id="reference" name="reference" required>
                    </div>

                    <div class="mb-3">
                        <label for="lieu" class="form-label">Lieu</label>
                        <input type="text" class="form-control" id="lieu" name="lieu" required>
                    </div>

                    <div class="mb-3">
                        <label for="clientId" class="form-label">Client</label>
                        <select class="form-control" id="clientId" name="client.id" required>
                            <option value="">-- Sélectionner un client --</option>
                            <c:forEach items="${clients}" var="client">
                                <option value="${client.id}">${client.nom}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="regionId" class="form-label">Région</label>
                        <select class="form-control" id="regionId" required onchange="loadDistricts()">
                            <option value="">-- Sélectionner une région --</option>
                            <c:forEach items="${regions}" var="region">
                                <option value="${region.id}">${region.libelle}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="districtId" class="form-label">District</label>
                        <select class="form-control" id="districtId" required onchange="loadCommunes()">
                            <option value="">-- Sélectionner un district --</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="communeId" class="form-label">Commune</label>
                        <select class="form-control" id="communeId" name="commune.id" required>
                            <option value="">-- Sélectionner une commune --</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="statutId" class="form-label">Statut Initial</label>
                        <select class="form-control" id="statutId" name="statutId" required>
                            <option value="">-- Sélectionner un statut --</option>
                            <c:forEach items="${statuts}" var="statut">
                                <option value="${statut.id}">${statut.libelle}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label for="commentaire" class="form-label">Commentaire</label>
                        <textarea class="form-control" id="commentaire" name="commentaire" rows="3"></textarea>
                    </div>

                    <button type="submit" class="btn btn-primary">Créer</button>
                    <a href="/forage-eau/demandes" class="btn btn-secondary">Annuler</a>
                </form>
            </div>

            <script>
                function loadDistricts() {
                    const regionId = document.getElementById('regionId').value;
                    if (!regionId) return;

                    fetch('/forage-eau/api/districts?regionId=' + regionId)
                        .then(response => response.json())
                        .then(data => {
                            const select = document.getElementById('districtId');
                            select.innerHTML = '<option value="">-- Sélectionner un district --</option>';
                            data.forEach(district => {
                                select.innerHTML += `<option value="${district.id}">${district.libelle}</option>`;
                            });
                        });
                }

                function loadCommunes() {
                    const districtId = document.getElementById('districtId').value;
                    if (!districtId) return;

                    fetch('/forage-eau/api/communes?districtId=' + districtId)
                        .then(response => response.json())
                        .then(data => {
                            const select = document.getElementById('communeId');
                            select.innerHTML = '<option value="">-- Sélectionner une commune --</option>';
                            data.forEach(commune => {
                                select.innerHTML += `<option value="${commune.id}">${commune.libelle}</option>`;
                            });
                        });
                }
            </script>
        </body>

        </html>