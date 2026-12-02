package com.projeto.repository;

import com.projeto.model.Cliente;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface ClienteRepository extends CrudRepository<Cliente, Long> {
    Optional<Cliente> findByCpfAndSenha(String cpf, String senha);
    Optional<Cliente> findByCpf(String cpf);
}