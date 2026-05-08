package com.test.salama.controller;

import com.test.salama.entity.*;
import com.test.salama.service.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/devis")
public class DevisController {

    @Autowired
    private DevisService devisService;

    @Autowired
    private ClientService clientService;

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private DetailDevisService detailDevisService;

    // List all quotes
    @GetMapping
    public String listDevis(Model model) {
        List<Devis> devis = devisService.findAll();
        model.addAttribute("devis", devis);
        return "devis/list";
    }

    // Show form to create new quote
    @GetMapping("/nouveau")
    public String showCreateForm(Model model) {
        model.addAttribute("devis", new Devis());
        model.addAttribute("clients", clientService.getAllClients());
        model.addAttribute("demandes", demandeService.getAllDemandes());
        return "devis/form";
    }

    // Create new quote (with details)
    @PostMapping("/save")
    public String saveDevis(@ModelAttribute Devis devis,
                            @RequestParam String[] designations,
                            @RequestParam Integer[] quantites,
                            @RequestParam java.math.BigDecimal[] prixUnitaires) {
        devis.setDateDevis(LocalDate.now());
        Devis savedDevis = devisService.save(devis);
        
        // Save details
        for (int i = 0; i < designations.length; i++) {
            if (designations[i] != null && !designations[i].isEmpty()) {
                DetailDevis detail = new DetailDevis();
                detail.setDesignation(designations[i]);
                detail.setQuantite(quantites[i]);
                detail.setPrixUnitaire(prixUnitaires[i]);
                detail.setMontant(prixUnitaires[i].multiply(new java.math.BigDecimal(quantites[i])));
                detail.setDevis(savedDevis);
                detailDevisService.save(detail);
            }
        }
        
        return "redirect:/devis";
    }

    // Show quote details
    @GetMapping("/{id}")
    public String showDevis(@PathVariable Long id, Model model) {
        Optional<Devis> devis = devisService.findById(id);
        if (devis.isPresent()) {
            model.addAttribute("devis", devis.get());
            model.addAttribute("details", detailDevisService.findByDevisId(id));
            return "devis/detail";
        }
        return "redirect:/devis";
    }

    // Edit quote
    @GetMapping("/{id}/edit")
    public String showEditForm(@PathVariable Long id, Model model) {
        Optional<Devis> devis = devisService.findById(id);
        if (devis.isPresent()) {
            model.addAttribute("devis", devis.get());
            model.addAttribute("clients", clientService.getAllClients());
            model.addAttribute("demandes", demandeService.getAllDemandes());
            model.addAttribute("details", detailDevisService.findByDevisId(id));
            return "devis/form";
        }
        return "redirect:/devis";
    }

    // Delete quote
    @PostMapping("/{id}/delete")
    public String deleteDevis(@PathVariable Long id) {
        devisService.delete(id);
        return "redirect:/devis";
    }
}
