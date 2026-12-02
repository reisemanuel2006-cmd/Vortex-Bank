<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="layouttopo.jsp"/>

<div class="row">
    <div class="card">
        <h1>🔑 Login - Vortex Bank</h1>
        
        <c:if test="${not empty erro}">
            <p style="color: red; font-weight: bold;">${erro}</p>
        </c:if>
        
        <form method="post" action="/login">
            <label>CPF:</label>
            <input type="text" name="cpf" maxlength="14" placeholder="000.000.000-00" required>
            
            <label>Senha:</label>
            <input type="password" name="senha" required>
            
            <button type="submit">Entrar</button>
        </form>
        
        <p style="margin-top: 15px;">
            Não tem conta? <a href="/cadastrar">Cadastre-se agora</a>
        </p>
    </div>
</div>

<jsp:include page="layoutrodape.jsp"/>
