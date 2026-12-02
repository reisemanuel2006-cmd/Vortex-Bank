package com.projeto.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.projeto.model.Cliente;
import com.projeto.service.ClienteService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    @Autowired
    private ClienteService clienteService;

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @PostMapping("/login")
    public String autenticar(@RequestParam String email, @RequestParam String senha, HttpSession session, Model model) {
        Cliente cliente = clienteService.autenticar(email, senha);
        if (cliente != null) {
            session.setAttribute("clienteLogado", cliente);
            return "redirect:/dashboard";
        }
        model.addAttribute("erro", "Email ou senha inválidos");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    @GetMapping("/cadastrar")
    public String cadastrar() {
        return "cadastrar";
    }

    @PostMapping("/cadastrar")
    public String salvarCliente(@RequestParam String nome, @RequestParam String email, @RequestParam String senha, Model model) {
        try {
            clienteService.cadastrar(nome, email, senha);
            model.addAttribute("mensagem", "Cadastro realizado com sucesso!");
            return "login";
        } catch (Exception e) {
            model.addAttribute("erro", e.getMessage());
            return "cadastrar";
        }
    }
}
