package com.projeto.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.projeto.model.Cliente;
import com.projeto.service.TransacaoService;

import jakarta.servlet.http.HttpSession;

@Controller
public class TransferenciaController {

    @Autowired
    private TransacaoService transacaoService;

    @GetMapping("/transferir")
    public String transferir(HttpSession session, Model model) {
        Cliente cliente = (Cliente) session.getAttribute("clienteLogado");
        if (cliente == null) {
            return "redirect:/login";
        }
        model.addAttribute("cliente", cliente);
        return "transferir";
    }

    @PostMapping("/transferir")
    public String realizarTransferencia(
            @RequestParam Long contaOrigem,
            @RequestParam String contaDestino,
            @RequestParam Double valor,
            HttpSession session,
            Model model) {
        Cliente cliente = (Cliente) session.getAttribute("clienteLogado");
        if (cliente == null) {
            return "redirect:/login";
        }
        try {
            transacaoService.transferir(contaOrigem, contaDestino, valor);
            model.addAttribute("mensagem", "Transferência realizada com sucesso!");
        } catch (Exception e) {
            model.addAttribute("erro", e.getMessage());
        }
        model.addAttribute("cliente", cliente);
        return "transferir";
    }
}
