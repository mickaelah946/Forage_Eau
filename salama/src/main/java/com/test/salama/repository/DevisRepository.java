package com.test.salama.repository;

import com.test.salama.entity.Devis;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DevisRepository extends JpaRepository<Devis, Long> {
    List<Devis> findByDemandeId(Long demandeId);
    List<Devis> findByClientId(Long clientId);
}
