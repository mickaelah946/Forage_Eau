package com.test.salama.entity;

import java.time.LocalDate;
import java.util.List;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name = "devis")
public class Devis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "reference", nullable = false, unique = true, length = 50)
    private String reference;

    @Column(name = "date_devis", nullable = false)
    private LocalDate dateDevis;

    @Column(name = "detail", length = 500)
    private String detail;

    @ManyToOne
    @JoinColumn(name = "id_client", nullable = false)
    private Client client;

    @ManyToOne
    @JoinColumn(name = "id_demande", nullable = false)
    private Demande demande;

    @OneToMany(mappedBy = "devis", cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonIgnore
    private List<DetailDevis> details;

    // Constructors
    public Devis() {
    }

    public Devis(String reference, LocalDate dateDevis, String detail, Client client, Demande demande) {
        this.reference = reference;
        this.dateDevis = dateDevis;
        this.detail = detail;
        this.client = client;
        this.demande = demande;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getReference() {
        return reference;
    }

    public void setReference(String reference) {
        this.reference = reference;
    }

    public LocalDate getDateDevis() {
        return dateDevis;
    }

    public void setDateDevis(LocalDate dateDevis) {
        this.dateDevis = dateDevis;
    }

    public String getDetail() {
        return detail;
    }

    public void setDetail(String detail) {
        this.detail = detail;
    }

    public Client getClient() {
        return client;
    }

    public void setClient(Client client) {
        this.client = client;
    }

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }

    public List<DetailDevis> getDetails() {
        return details;
    }

    public void setDetails(List<DetailDevis> details) {
        this.details = details;
    }

    @Override
    public String toString() {
        return "Devis{" +
                "id=" + id +
                ", reference='" + reference + '\'' +
                ", dateDevis=" + dateDevis +
                ", detail='" + detail + '\'' +
                '}';
    }
}
