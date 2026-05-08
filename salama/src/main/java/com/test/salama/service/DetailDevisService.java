package com.test.salama.service;

import com.test.salama.entity.DetailDevis;
import com.test.salama.repository.DetailDevisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DetailDevisService {

    @Autowired
    private DetailDevisRepository detailDevisRepository;

    public DetailDevis save(DetailDevis detailDevis) {
        return detailDevisRepository.save(detailDevis);
    }

    public Optional<DetailDevis> findById(Long id) {
        return detailDevisRepository.findById(id);
    }

    public List<DetailDevis> findAll() {
        return detailDevisRepository.findAll();
    }

    public List<DetailDevis> findByDevisId(Long devisId) {
        return detailDevisRepository.findByDevisId(devisId);
    }

    public void delete(Long id) {
        detailDevisRepository.deleteById(id);
    }
}
