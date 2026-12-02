package com.projeto.repository;

import com.projeto.model.Conta;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface ContaRepository extends CrudRepository<Conta, Long> {
    
    Optional<Conta> findByNumero(String numero);
}
