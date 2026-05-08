package com.test.salama.repository;

import com.test.salama.entity.Demande;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface DemandeRepository extends JpaRepository<Demande, Long> {
    List<Demande> findByClientId(Long clientId);
    List<Demande> findByCommuneId(Long communeId);
}
