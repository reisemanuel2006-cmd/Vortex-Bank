package com.projeto.model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDateTime;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Transacao {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private LocalDateTime data = LocalDateTime.now();
    private String tipo;
    private Double valor;
    private String descricao;

    @ManyToOne
    private Conta contaOrigem;

    @ManyToOne
    private Conta contaDestino;
}