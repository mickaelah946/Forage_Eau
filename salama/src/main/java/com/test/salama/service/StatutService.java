package com.test.salama.service;

import com.test.salama.entity.Statut;
import com.test.salama.repository.StatutRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class StatutService {

    @Autowired
    private StatutRepository statutRepository;

    public List<Statut> getAllStatuts() {
        return statutRepository.findAll();
    }

    public Optional<Statut> getStatutById(Long id) {
        return statutRepository.findById(id);
    }

    public Statut saveStatut(Statut statut) {
        return statutRepository.save(statut);
    }

    public void deleteStatut(Long id) {
        statutRepository.deleteById(id);
    }
}
