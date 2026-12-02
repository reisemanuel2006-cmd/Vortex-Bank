<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <title>Vortex Bank</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" type="text/css" href="css/estilo.css">
</head>
<body>
    <header>
        <img src="imagens/Vortex_Bank.jpg" alt="Logotipo do Vortex_Bank">
    </header> 
    <nav>
        <a href="/index">🏠 Home</a>
        <a href="/contato">📞 Contato</a>
        <a href="/cadastrar">📝 Cadastrar Conta</a>
        <a href="/login">🔑 Login</a>
        <c:if test="${not empty sessionScope.clienteLogado}">
            <a href="/dashboard">🏠 Dashboard</a>
            <a href="/transferir">💸 Transferir</a>
            <a href="/extrato">📊 Extrato</a>
        </c:if>
        <a href="/admin">👨‍💼 Admin</a>
        <c:if test="${not empty sessionScope.clienteLogado}">
            <a href="/logout" style="color: #ff4d4d;">🚪 Sair</a>
        </c:if>
        <div style="float:right">
            <form method="GET" action="/pesquisar">
                <input type="search" name="palavra" placeholder="Buscar...">
                <button>Pesquisar</button>
            </form>
        </div>
    </nav>
    <main>
