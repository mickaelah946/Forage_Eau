package com.test.salama.repository;

import com.test.salama.entity.DetailDevis;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface DetailDevisRepository extends JpaRepository<DetailDevis, Long> {
    List<DetailDevis> findByDevisId(Long devisId);
}
