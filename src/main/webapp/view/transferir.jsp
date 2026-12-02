<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="layouttopo.jsp"/>

<div class="row">
    <div class="card">
        <h1>💸 Realizar Transferência</h1>
        
        <form method="post" action="/transferir">
            <label>Número da Conta de Destino:</label>
            <input type="text" name="numeroDestino" placeholder="Ex: 123456" required>
            
            <label>Valor da Transferência (R$):</label>
            <input type="number" step="0.01" name="valor" min="0.01" required>
            
            <button type="submit">Confirmar Transferência</button>
        </form>
        
        <p><a href="/dashboard">← Voltar ao Dashboard</a></p>
    </div>
</div>

<jsp:include page="layoutrodape.jsp"/>
