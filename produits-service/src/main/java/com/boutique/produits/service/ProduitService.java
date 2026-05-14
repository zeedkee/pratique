package com.boutique.produits.service;

import com.boutique.produits.entity.Produit;
import com.boutique.produits.repository.ProduitRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ProduitService {

    private final ProduitRepository produitRepository;

    @Cacheable(value = "produits", key = "'all'", condition = "#categorieId == null")
    public List<Produit> getAllProduits(Long categorieId) {
        if (categorieId != null) {
            return produitRepository.findByCategorieId(categorieId);
        }
        return produitRepository.findAll();
    }

    public Optional<Produit> getProduitById(Long id) {
        return produitRepository.findById(id);
    }

    @CacheEvict(value = "produits", allEntries = true)
    public Produit createProduit(Produit produit) {
        return produitRepository.save(produit);
    }
}