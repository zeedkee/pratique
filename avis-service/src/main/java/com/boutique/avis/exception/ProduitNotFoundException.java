package com.boutique.avis.exception;

public class ProduitNotFoundException extends RuntimeException {
    public ProduitNotFoundException(Long produitId) {
        super("Produit non trouvé avec l'id: " + produitId);
    }
}