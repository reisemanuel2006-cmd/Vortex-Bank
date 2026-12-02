package com.projeto.service;

import com.projeto.model.Cliente;
import com.projeto.model.Conta;
import com.projeto.repository.ClienteRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.Optional;

@Service
public class ClienteService {

    @Autowired
    private ClienteRepository clienteRepository;

    public Cliente buscarPorId(Long id) {
        return clienteRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Cliente não encontrado"));
    }

    public void excluir(Long id) {
        clienteRepository.deleteById(id);
    }

    public Cliente salvar(Cliente cliente) {
        if (cliente.getConta() == null) {
            Conta conta = new Conta();
            conta.setNumero(String.format("%06d", (int) (Math.random() * 999999)));
            cliente.setConta(conta);
        }
        return clienteRepository.save(cliente);
    }

    public Optional<Cliente> findByCpfAndSenha(String cpf, String senha) {
        return clienteRepository.findByCpfAndSenha(cpf, senha);
    }

    public Iterable<Cliente> listarTodos() {
        return clienteRepository.findAll();
    }
}
