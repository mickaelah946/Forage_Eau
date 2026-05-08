<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>
                <c:choose>
                    <c:when test="${devis.id != null}">Modifier</c:when>
                    <c:otherwise>Créer</c:otherwise>
                </c:choose> Devis
            </title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <style>
                .form-container {
                    max-width: 1000px;
                    margin: 30px auto;
                    padding: 20px;
                    border: 1px solid #ddd;
                    border-radius: 8px;
                    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
                }

                .detail-row {
                    margin-top: 15px;
                    padding: 15px;
                    background-color: #f8f9fa;
                    border-radius: 5px;
                    border-left: 4px solid #007bff;
                }

                .btn-remove-detail {
                    margin-top: 30px;
                }

                .total-section {
                    background-color: #e7f3ff;
                    padding: 20px;
                    border-radius: 5px;
                    margin-top: 20px;
                    text-align: right;
                    font-size: 18px;
                    font-weight: bold;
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

            <div class="container form-container">
                <h2 class="mb-4">
                    <c:choose>
                        <c:when test="${devis.id != null}">📝 Modifier Devis</c:when>
                        <c:otherwise>➕ Créer Nouveau Devis</c:otherwise>
                    </c:choose>
                </h2>

                <form action="/forage-eau/devis/save" method="POST">
                    <c:if test="${devis.id != null}">
                        <input type="hidden" name="id" value="${devis.id}">
                    </c:if>

                    <!-- Client and Demande Selection -->
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <label for="client" class="form-label">Client *</label>
                            <select class="form-control" id="client" name="client.id" required>
                                <option value="">-- Sélectionnez un client --</option>
                                <c:forEach var="client" items="${clients}">
                                    <option value="${client.id}" <c:if test="${devis.client.id == client.id}">selected
                                        </c:if>>
                                        ${client.nom}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="demande" class="form-label">Demande *</label>
                            <select class="form-control" id="demande" name="demande.id" required>
                                <option value="">-- Sélectionnez une demande --</option>
                                <c:forEach var="demande" items="${demandes}">
                                    <option value="${demande.id}" <c:if test="${devis.demande.id == demande.id}">
                                        selected</c:if>>
                                        ${demande.reference} - ${demande.lieu}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <!-- Reference and Detail -->
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <label for="reference" class="form-label">Référence Devis *</label>
                            <input type="text" class="form-control" id="reference" name="reference"
                                value="${devis.reference}" placeholder="Ex: DEVIS-001" required>
                        </div>
                        <div class="col-md-6">
                            <label for="detail" class="form-label">Détail/Description</label>
                            <textarea class="form-control" id="detail" name="detail" rows="2"
                                placeholder="Description du devis">${devis.detail}</textarea>
                        </div>
                    </div>

                    <!-- Details Table Header -->
                    <h4 class="mt-5 mb-3">Détails du Devis</h4>
                    <div id="detailsContainer">
                        <c:choose>
                            <c:when test="${not empty details}">
                                <c:forEach var="detail" items="${details}" varStatus="loop">
                                    <div class="detail-row" data-row="${loop.index}">
                                        <div class="row">
                                            <div class="col-md-3">
                                                <label class="form-label">Désignation</label>
                                                <input type="text" class="form-control designation" name="designations"
                                                    value="${detail.designation}" placeholder="Ex: Forage 100m"
                                                    required>
                                            </div>
                                            <div class="col-md-2">
                                                <label class="form-label">Quantité</label>
                                                <input type="number" class="form-control quantite" name="quantites"
                                                    value="${detail.quantite}" min="1" required>
                                            </div>
                                            <div class="col-md-3">
                                                <label class="form-label">Prix Unitaire</label>
                                                <input type="number" class="form-control prixUnitaire"
                                                    name="prixUnitaires" value="${detail.prixUnitaire}" step="0.01"
                                                    min="0" required>
                                            </div>
                                            <div class="col-md-2">
                                                <label class="form-label">Montant</label>
                                                <input type="text" class="form-control montant" readonly
                                                    value="${detail.montant}">
                                            </div>
                                            <div class="col-md-2">
                                                <button type="button"
                                                    class="btn btn-danger btn-sm btn-remove-detail mt-4">
                                                    Supprimer
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <!-- Default empty rows -->
                                <div class="detail-row" data-row="0">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <label class="form-label">Désignation</label>
                                            <input type="text" class="form-control designation" name="designations"
                                                placeholder="Ex: Forage 100m" required>
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Quantité</label>
                                            <input type="number" class="form-control quantite" name="quantites" min="1"
                                                required>
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label">Prix Unitaire</label>
                                            <input type="number" class="form-control prixUnitaire" name="prixUnitaires"
                                                step="0.01" min="0" required>
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Montant</label>
                                            <input type="text" class="form-control montant" readonly>
                                        </div>
                                        <div class="col-md-2">
                                            <button type="button" class="btn btn-danger btn-sm btn-remove-detail mt-4">
                                                Supprimer
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <div class="detail-row" data-row="1">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <label class="form-label">Désignation</label>
                                            <input type="text" class="form-control designation" name="designations"
                                                placeholder="Ex: Tuyauterie PVC">
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Quantité</label>
                                            <input type="number" class="form-control quantite" name="quantites" min="1">
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label">Prix Unitaire</label>
                                            <input type="number" class="form-control prixUnitaire" name="prixUnitaires"
                                                step="0.01" min="0">
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Montant</label>
                                            <input type="text" class="form-control montant" readonly>
                                        </div>
                                        <div class="col-md-2">
                                            <button type="button" class="btn btn-danger btn-sm btn-remove-detail mt-4">
                                                Supprimer
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <div class="detail-row" data-row="2">
                                    <div class="row">
                                        <div class="col-md-3">
                                            <label class="form-label">Désignation</label>
                                            <input type="text" class="form-control designation" name="designations"
                                                placeholder="Ex: Pompe immergée">
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Quantité</label>
                                            <input type="number" class="form-control quantite" name="quantites" min="1">
                                        </div>
                                        <div class="col-md-3">
                                            <label class="form-label">Prix Unitaire</label>
                                            <input type="number" class="form-control prixUnitaire" name="prixUnitaires"
                                                step="0.01" min="0">
                                        </div>
                                        <div class="col-md-2">
                                            <label class="form-label">Montant</label>
                                            <input type="text" class="form-control montant" readonly>
                                        </div>
                                        <div class="col-md-2">
                                            <button type="button" class="btn btn-danger btn-sm btn-remove-detail mt-4">
                                                Supprimer
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <button type="button" class="btn btn-secondary mt-3" id="addDetailBtn">+ Ajouter une ligne</button>

                    <!-- Total Section -->
                    <div class="total-section">
                        Montant Total: <span id="totalAmount">0.00</span> Ar
                    </div>

                    <!-- Action Buttons -->
                    <div class="mt-4">
                        <button type="submit" class="btn btn-primary btn-lg">
                            <c:choose>
                                <c:when test="${devis.id != null}">Mettre à jour</c:when>
                                <c:otherwise>Créer Devis</c:otherwise>
                            </c:choose>
                        </button>
                        <a href="/forage-eau/devis" class="btn btn-secondary btn-lg">Annuler</a>
                    </div>
                </form>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            <script>
                let detailCount = document.querySelectorAll('.detail-row').length;

                // Calculate montant and total when inputs change
                document.addEventListener('change', function (e) {
                    if (e.target.classList.contains('quantite') || e.target.classList.contains('prixUnitaire')) {
                        const row = e.target.closest('.detail-row');
                        const quantite = parseFloat(row.querySelector('.quantite').value) || 0;
                        const prixUnitaire = parseFloat(row.querySelector('.prixUnitaire').value) || 0;
                        const montant = quantite * prixUnitaire;
                        row.querySelector('.montant').value = montant.toFixed(2);
                        updateTotal();
                    }
                });

                document.addEventListener('input', function (e) {
                    if (e.target.classList.contains('quantite') || e.target.classList.contains('prixUnitaire')) {
                        const row = e.target.closest('.detail-row');
                        const quantite = parseFloat(row.querySelector('.quantite').value) || 0;
                        const prixUnitaire = parseFloat(row.querySelector('.prixUnitaire').value) || 0;
                        const montant = quantite * prixUnitaire;
                        row.querySelector('.montant').value = montant.toFixed(2);
                        updateTotal();
                    }
                });

                function updateTotal() {
                    let total = 0;
                    document.querySelectorAll('.montant').forEach(input => {
                        total += parseFloat(input.value) || 0;
                    });
                    document.getElementById('totalAmount').textContent = total.toFixed(2);
                }

                // Add new detail row
                document.getElementById('addDetailBtn').addEventListener('click', function () {
                    const container = document.getElementById('detailsContainer');
                    const newRow = document.createElement('div');
                    newRow.className = 'detail-row';
                    newRow.dataset.row = detailCount++;
                    newRow.innerHTML = `
            <div class="row">
                <div class="col-md-3">
                    <label class="form-label">Désignation</label>
                    <input type="text" class="form-control designation" name="designations" placeholder="Nouvelle ligne">
                </div>
                <div class="col-md-2">
                    <label class="form-label">Quantité</label>
                    <input type="number" class="form-control quantite" name="quantites" min="1">
                </div>
                <div class="col-md-3">
                    <label class="form-label">Prix Unitaire</label>
                    <input type="number" class="form-control prixUnitaire" name="prixUnitaires" step="0.01" min="0">
                </div>
                <div class="col-md-2">
                    <label class="form-label">Montant</label>
                    <input type="text" class="form-control montant" readonly>
                </div>
                <div class="col-md-2">
                    <button type="button" class="btn btn-danger btn-sm btn-remove-detail mt-4">
                        Supprimer
                    </button>
                </div>
            </div>
        `;
                    container.appendChild(newRow);
                    updateTotal();
                });

                // Remove detail row
                document.addEventListener('click', function (e) {
                    if (e.target.classList.contains('btn-remove-detail')) {
                        e.preventDefault();
                        const rows = document.querySelectorAll('.detail-row');
                        if (rows.length > 1) {
                            e.target.closest('.detail-row').remove();
                            updateTotal();
                        } else {
                            alert('Il faut au moins une ligne dans le devis');
                        }
                    }
                });

                // Initial total calculation
                updateTotal();
            </script>
        </body>

        </html>