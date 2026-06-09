package com.test.salama.controller;

import java.time.LocalDate;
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

import com.test.salama.entity.DetailDevis;
import com.test.salama.entity.Devis;
import com.test.salama.service.ClientService;
import com.test.salama.service.DemandeService;
import com.test.salama.service.DetailDevisService;
import com.test.salama.service.DevisService;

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
        
        // Load details for each devis
        for (Devis d : devis) {
            List<DetailDevis> details = detailDevisService.findByDevisId(d.getId());
            d.setDetails(details);
        }
        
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
            List<DetailDevis> details = detailDevisService.findByDevisId(id);
            java.math.BigDecimal total = details.stream()
                .map(DetailDevis::getMontant)
                .reduce(java.math.BigDecimal.ZERO, java.math.BigDecimal::add);
            
            model.addAttribute("devis", devis.get());
            model.addAttribute("details", details);
            model.addAttribute("totalAmount", total);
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
