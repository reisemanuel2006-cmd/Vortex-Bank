
package com.projeto.service;

import com.projeto.model.Conta;
import com.projeto.repository.ContaRepository;
import org.springframework.stereotype.Service;
import java.util.Optional;

@Service
public class ContaService {

    private final ContaRepository contaRepository;

    public ContaService(ContaRepository contaRepository) {
        this.contaRepository = contaRepository;
    }

    public Conta salvar(Conta conta) {
        return contaRepository.save(conta);
    }

    public Optional<Conta> buscarPorNumero(String numero) {
        return contaRepository.findByNumero(numero);
    }
}