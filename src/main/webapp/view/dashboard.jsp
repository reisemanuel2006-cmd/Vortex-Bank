<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="layouttopo.jsp"/>

<div class="row">
    <div class="card">
        <h1>🏠 Dashboard - Vortex Bank</h1>
        <h2>Olá, ${cliente.nome}!</h2>
        
        <div style="background: #0F2C5A; color: white; padding: 20px; border-radius: 8px; margin: 20px 0;">
            <h3>Conta: ${cliente.conta.agencia} / ${cliente.conta.numero}</h3>
            <h2>Saldo: R$ <fmt:formatNumber value="${cliente.conta.saldo}" pattern="#,##0.00"/></h2>
        </div>
        
        <div style="display: flex; gap: 15px; flex-wrap: wrap;">
            <a href="/transferir" class="btn">💸 Transferir</a>
            <a href="/extrato" class="btn">📜 Extrato</a>
            <a href="/logout" class="btn" style="background-color: #dc3545;">🚪 Sair</a>
        </div>
    </div>
</div>

<jsp:include page="layoutrodape.jsp"/>
