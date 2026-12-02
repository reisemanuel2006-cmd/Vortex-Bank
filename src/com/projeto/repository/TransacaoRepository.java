package com.projeto.repository;

import com.projeto.model.Conta;
import com.projeto.model.Transacao;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface TransacaoRepository extends CrudRepository<Transacao, Long> {
    
    List<Transacao> findByContaOrigemOrContaDestino(Conta contaOrigem, Conta contaDestino);
}