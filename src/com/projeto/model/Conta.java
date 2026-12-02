package com.projeto.model;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Conta {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String agencia = "0001";
    private String numero;
    private Double saldo = 0.0;

    @OneToOne(mappedBy = "conta")
    private Cliente cliente;
}
