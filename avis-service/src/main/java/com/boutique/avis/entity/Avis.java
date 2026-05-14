package com.boutique.avis.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Avis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private Long produitId;

    private String auteur;

    private String commentaire;

    @Column(nullable = false)
    private Integer note; // 1 to 5
}