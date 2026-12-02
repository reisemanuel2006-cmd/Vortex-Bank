package com.projeto.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.projeto.model.Cliente;
import com.projeto.service.TransacaoService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ExtratoController {

    @Autowired
    private TransacaoService transacaoService;

    @GetMapping("/extrato")
    public String extrato(@RequestParam(required = false) Long contaId, HttpSession session, Model model) {
        Cliente cliente = (Cliente) session.getAttribute("clienteLogado");
        if (cliente == null) {
            return "redirect:/login";
        }
        model.addAttribute("cliente", cliente);
        if (contaId != null) {
            model.addAttribute("transacoes", transacaoService.listarPorConta(contaId));
        }
        return "extrato";
    }
}
