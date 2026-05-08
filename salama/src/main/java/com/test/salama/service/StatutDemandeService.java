package com.test.salama.service;

import com.test.salama.entity.StatutDemande;
import com.test.salama.repository.StatutDemandeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class StatutDemandeService {

    @Autowired
    private StatutDemandeRepository statutDemandeRepository;

    public List<StatutDemande> getAllStatutDemandes() {
        return statutDemandeRepository.findAll();
    }

    public Optional<StatutDemande> getStatutDemandeById(Long id) {
        return statutDemandeRepository.findById(id);
    }

    public List<StatutDemande> getByDemandeId(Long demandeId) {
        return statutDemandeRepository.findByDemandeId(demandeId);
    }

    public Optional<StatutDemande> getLatestByDemandeId(Long demandeId) {
        return statutDemandeRepository.findLatestByDemandeId(demandeId);
    }

    public StatutDemande saveStatutDemande(StatutDemande statutDemande) {
        return statutDemandeRepository.save(statutDemande);
    }

    public void deleteStatutDemande(Long id) {
        statutDemandeRepository.deleteById(id);
    }
}
