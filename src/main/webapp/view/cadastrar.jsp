<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="layouttopo.jsp"/>
<div class="row">
    <div class="card">
        <h1>📝 Cadastro de Nova Conta - Vortex Bank</h1>
        <c:if test="${not empty erro}">
            <p style="color: red; font-weight: bold;">${erro}</p>
        </c:if>
        <form method="post" action="/cadastrar">
            <label>Nome Completo:</label>
            <input type="text" name="nome" maxlength="200" required>
            <label>CPF:</label>
            <input type="text" name="cpf" maxlength="14" placeholder="000.000.000-00" required>
            <label>E-mail:</label>
            <input type="email" name="email" maxlength="200" required>   
            <label>Telefone:</label>
            <input type="text" name="telefone" maxlength="20" required>      
            <label>Endereço:</label>
            <input type="text" name="endereco" maxlength="300" required>            
            <label>Senha:</label>
            <input type="password" name="senha" required>    
            <button type="submit">Cadastrar Conta</button>
        </form>
    </div>
</div>
<jsp:include page="layoutrodape.jsp"/>
