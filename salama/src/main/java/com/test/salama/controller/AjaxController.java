package com.test.salama.controller;

import java.util.LinkedHashMap;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.test.salama.entity.Commune;
import com.test.salama.entity.District;
import com.test.salama.service.CommuneService;
import com.test.salama.service.DistrictService;

@RestController
public class AjaxController {

    @Autowired
    private DistrictService districtService;

    @Autowired
    private CommuneService communeService;

    // Get districts by region (returns only id and libelle)
    @GetMapping("/api/districts")
    public List<LinkedHashMap<String, Object>> getDistrictsByRegion(@RequestParam Long regionId) {
        List<District> districts = districtService.getDistrictsByRegionId(regionId);
        return districts.stream()
            .map(d -> {
                LinkedHashMap<String, Object> map = new LinkedHashMap<>();
                map.put("id", d.getId());
                map.put("libelle", d.getLibelle());
                return map;
            })
            .toList();
    }

    // Get communes by district (returns only id and libelle)
    @GetMapping("/api/communes")
    public List<LinkedHashMap<String, Object>> getCommunesByDistrict(@RequestParam Long districtId) {
        List<Commune> communes = communeService.getCommunesByDistrictId(districtId);
        return communes.stream()
            .map(c -> {
                LinkedHashMap<String, Object> map = new LinkedHashMap<>();
                map.put("id", c.getId());
                map.put("libelle", c.getLibelle());
                return map;
            })
            .toList();
    }
}
