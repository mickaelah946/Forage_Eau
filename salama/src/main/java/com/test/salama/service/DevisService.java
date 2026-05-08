package com.test.salama.service;

import com.test.salama.entity.Devis;
import com.test.salama.repository.DevisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class DevisService {

    @Autowired
    private DevisRepository devisRepository;

    public Devis save(Devis devis) {
        return devisRepository.save(devis);
    }

    public Optional<Devis> findById(Long id) {
        return devisRepository.findById(id);
    }

    public List<Devis> findAll() {
        return devisRepository.findAll();
    }

    public List<Devis> findByDemandeId(Long demandeId) {
        return devisRepository.findByDemandeId(demandeId);
    }

    public List<Devis> findByClientId(Long clientId) {
        return devisRepository.findByClientId(clientId);
    }

    public void delete(Long id) {
        devisRepository.deleteById(id);
    }
}
