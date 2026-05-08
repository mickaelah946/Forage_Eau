package com.test.salama.repository;

import com.test.salama.entity.StatutDemande;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface StatutDemandeRepository extends JpaRepository<StatutDemande, Long> {
    List<StatutDemande> findByDemandeId(Long demandeId);
    
    @Query("SELECT sd FROM StatutDemande sd WHERE sd.demande.id = ?1 ORDER BY sd.dateChangement DESC LIMIT 1")
    Optional<StatutDemande> findLatestByDemandeId(Long demandeId);
}
