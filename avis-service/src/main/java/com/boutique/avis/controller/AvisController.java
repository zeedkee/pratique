package com.boutique.avis.controller;

import com.boutique.avis.entity.Avis;
import com.boutique.avis.service.AvisService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/avis")
@RequiredArgsConstructor
public class AvisController {

    private final AvisService avisService;

    @GetMapping("/{produitId}")
    public List<Avis> getAvisByProduitId(@PathVariable Long produitId) {
        return avisService.getAvisByProduitId(produitId);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public Avis createAvis(@RequestBody Avis avis) {
        return avisService.createAvis(avis);
    }
}