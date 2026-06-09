package com.test.salama.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.test.salama.entity.Demande;
import com.test.salama.service.ClientService;
import com.test.salama.service.CommuneService;
import com.test.salama.service.DemandeService;
import com.test.salama.service.RegionService;
import com.test.salama.service.StatutService;

@Controller
@RequestMapping("/demandes")
public class DemandeController {

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private ClientService clientService;

    @Autowired
    private CommuneService communeService;

    @Autowired
    private StatutService statutService;

    @Autowired
    private RegionService regionService;

    // List all demands
    @GetMapping
    public String listDemandes(Model model) {
        List<Demande> demandes = demandeService.getAllDemandes();
        
        // Load current status for each demand
        for (Demande demande : demandes) {
            demandeService.getCurrentStatus(demande.getId()).ifPresent(statutDemande -> {
                demande.setCurrentStatut(statutDemande.getStatut());
            });
        }
        
        model.addAttribute("demandes", demandes);
        return "demandes/list";
    }

    // Show form to create new demand
    @GetMapping("/nouveau")
    public String showCreateForm(Model model) {
        model.addAttribute("demande", new Demande());
        model.addAttribute("clients", clientService.getAllClients());
        model.addAttribute("regions", regionService.getAllRegions());
        model.addAttribute("communes", communeService.getAllCommunes());
        model.addAttribute("statuts", statutService.getAllStatuts());
        return "demandes/form";
    }

    // Save new demand
    @PostMapping("/save")
    public String saveDemande(@ModelAttribute Demande demande, 
                              @RequestParam Long statutId,
                              @RequestParam String commentaire) {
        demandeService.createDemande(demande, statutId, commentaire);
        return "redirect:/demandes";
    }

    // Show demand details
    @GetMapping("/{id}")
    public String showDemande(@PathVariable Long id, Model model) {
        Optional<Demande> demande = demandeService.getDemandeById(id);
        if (demande.isPresent()) {
            model.addAttribute("demande", demande.get());
            model.addAttribute("statusHistory", demandeService.getStatusHistory(id));
            model.addAttribute("currentStatus", demandeService.getCurrentStatus(id));
            model.addAttribute("statuts", statutService.getAllStatuts());
            return "demandes/detail";
        }
        return "redirect:/demandes";
    }

    // Change demand status
    @PostMapping("/{id}/change-status")
    public String changeDemandStatus(@PathVariable Long id,
                                     @RequestParam Long statutId,
                                     @RequestParam String commentaire) {
        demandeService.changeDemandeStatus(id, statutId, commentaire);
        return "redirect:/demandes/" + id;
    }

    // Delete demand
    @PostMapping("/{id}/delete")
    public String deleteDemande(@PathVariable Long id) {
        demandeService.deleteDemande(id);
        return "redirect:/demandes";
    }
}
