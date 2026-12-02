package com.projeto.service;

import com.projeto.model.Conta;
import com.projeto.model.Transacao;
import com.projeto.repository.TransacaoRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class TransacaoService {

    private final TransacaoRepository transacaoRepository;
    private final ContaService contaService;

    public TransacaoService(TransacaoRepository transacaoRepository, ContaService contaService) {
        this.transacaoRepository = transacaoRepository;
        this.contaService = contaService;
    }

    public boolean transferir(Conta origem, String numeroDestino, Double valor) {
        if (origem.getSaldo() < valor) {
            return false;
        }

        Optional<Conta> destinoOpt = contaService.buscarPorNumero(numeroDestino);
        if (destinoOpt.isEmpty()) {
            return false;
        }

        Conta destino = destinoOpt.get();

        origem.setSaldo(origem.getSaldo() - valor);
        destino.setSaldo(destino.getSaldo() + valor);

        Transacao transacao = new Transacao();
        transacao.setTipo("TRANSFERENCIA");
        transacao.setValor(valor);
        transacao.setDescricao("Transferência para conta " + numeroDestino);
        transacao.setContaOrigem(origem);
        transacao.setContaDestino(destino);

        contaService.salvar(origem);
        contaService.salvar(destino);
        transacaoRepository.save(transacao);

        return true;
    }

    public List<Transacao> findByConta(Conta conta) {
        return transacaoRepository.findByContaOrigemOrContaDestino(conta, conta);
    }
}