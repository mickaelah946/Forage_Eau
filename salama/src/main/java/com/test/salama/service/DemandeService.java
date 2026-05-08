package com.test.salama.service;

import com.test.salama.entity.Demande;
import com.test.salama.entity.Statut;
import com.test.salama.entity.StatutDemande;
import com.test.salama.repository.DemandeRepository;
import com.test.salama.repository.StatutDemandeRepository;
import com.test.salama.repository.StatutRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class DemandeService {

    @Autowired
    private DemandeRepository demandeRepository;

    @Autowired
    private StatutDemandeRepository statutDemandeRepository;

    @Autowired
    private StatutRepository statutRepository;

    public List<Demande> getAllDemandes() {
        return demandeRepository.findAll();
    }

    public Optional<Demande> getDemandeById(Long id) {
        return demandeRepository.findById(id);
    }

    public List<Demande> getDemandesByClientId(Long clientId) {
        return demandeRepository.findByClientId(clientId);
    }

    public List<Demande> getDemandesByCommuneId(Long communeId) {
        return demandeRepository.findByCommuneId(communeId);
    }

    // Create new demand with initial status
    public Demande createDemande(Demande demande, Long statutId, String commentaire) {
        Demande savedDemande = demandeRepository.save(demande);

        // Create the first status entry automatically
        Statut statut = statutRepository.findById(statutId).orElseThrow();
        StatutDemande statutDemande = new StatutDemande(
                LocalDateTime.now(),
                commentaire,
                savedDemande,
                statut
        );
        statutDemandeRepository.save(statutDemande);

        return savedDemande;
    }

    public Demande updateDemande(Demande demande) {
        return demandeRepository.save(demande);
    }

    public void deleteDemande(Long id) {
        demandeRepository.deleteById(id);
    }

    // Change the status of a demand
    public void changeDemandeStatus(Long demandeId, Long newStatutId, String commentaire) {
        Demande demande = demandeRepository.findById(demandeId)
                .orElseThrow(() -> new RuntimeException("Demande not found"));

        Statut statut = statutRepository.findById(newStatutId)
                .orElseThrow(() -> new RuntimeException("Statut not found"));

        StatutDemande statutDemande = new StatutDemande(
                LocalDateTime.now(),
                commentaire,
                demande,
                statut
        );
        statutDemandeRepository.save(statutDemande);
    }

    // Get the current status of a demand
    public Optional<StatutDemande> getCurrentStatus(Long demandeId) {
        return statutDemandeRepository.findLatestByDemandeId(demandeId);
    }

    // Get the status history of a demand
    public List<StatutDemande> getStatusHistory(Long demandeId) {
        return statutDemandeRepository.findByDemandeId(demandeId);
    }
}
