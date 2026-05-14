package com.boutique.avis.service;

import com.boutique.avis.client.ProduitClient;
import com.boutique.avis.entity.Avis;
import com.boutique.avis.exception.ProduitNotFoundException;
import com.boutique.avis.repository.AvisRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AvisService {

    private final AvisRepository avisRepository;
    private final ProduitClient produitClient;

    public List<Avis> getAvisByProduitId(Long produitId) {
        return avisRepository.findByProduitId(produitId);
    }

    public Avis createAvis(Avis avis) {
        // Verify product exists via Feign
        try {
            produitClient.getProduitById(avis.getProduitId());
        } catch (Exception e) {
            throw new ProduitNotFoundException(avis.getProduitId());
        }

        // Validate note
        if (avis.getNote() < 1 || avis.getNote() > 5) {
            throw new IllegalArgumentException("La note doit être entre 1 et 5");
        }

        return avisRepository.save(avis);
    }
}