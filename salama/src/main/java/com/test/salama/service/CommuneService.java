package com.test.salama.service;

import com.test.salama.entity.Commune;
import com.test.salama.repository.CommuneRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class CommuneService {

    @Autowired
    private CommuneRepository communeRepository;

    public List<Commune> getAllCommunes() {
        return communeRepository.findAll();
    }

    public Optional<Commune> getCommuneById(Long id) {
        return communeRepository.findById(id);
    }

    public List<Commune> getCommunesByDistrictId(Long districtId) {
        return communeRepository.findByDistrictId(districtId);
    }

    public Commune saveCommune(Commune commune) {
        return communeRepository.save(commune);
    }

    public void deleteCommune(Long id) {
        communeRepository.deleteById(id);
    }
}
