<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="layouttopo.jsp"/>
<div class="row">
    <div class="card">
        <h1>📢 Mensagem do Sistema</h1> 
        <c:if test="${not empty texto}">
            <div class="success-message">✅ ${texto}</div>
        </c:if>
        <c:if test="${not empty erro}">
            <div class="error-message">❌ ${erro}</div>
        </c:if>
        <div style="margin-top: 25px;">
            <a href="/dashboard" class="btn">Ir para Dashboard</a>
            <a href="/index" class="btn">Página Inicial</a>
        </div>
    </div>
</div>
<jsp:include page="layoutrodape.jsp"/>
