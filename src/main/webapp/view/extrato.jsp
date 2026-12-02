<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="layouttopo.jsp"/>
<div class="row">
    <div class="card">
        <h1>📊 Extrato Bancário</h1>
        <h2>${cliente.nome}</h2>
        <h3>Conta: ${cliente.conta.agencia} / ${cliente.conta.numero}</h3>
        <h3>Saldo Atual: R$ <fmt:formatNumber value="${cliente.conta.saldo}" pattern="#,##0.00"/></h3>
        <table>
            <thead>
                <tr>
                    <th>Data</th>
                    <th>Tipo</th>
                    <th>Descrição</th>
                    <th style="text-align: right;">Valor</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${transacoes}" var="t">
                    <tr>
                        <td><fmt:formatDate value="${t.data}" pattern="dd/MM/yyyy HH:mm"/></td>
                        <td><strong>${t.tipo}</strong></td>
                        <td>${t.descricao}</td>
                        <c:choose>
                            <c:when test="${t.valor >= 0}">
                                <td style="text-align: right; font-weight: bold; color: green;">
                                    <fmt:formatNumber value="${t.valor}" pattern="#,##0.00"/>
                                </td>
                            </c:when>
                            <c:otherwise>
                                <td style="text-align: right; font-weight: bold; color: red;">
                                    <fmt:formatNumber value="${t.valor}" pattern="#,##0.00"/>
                                </td>
                            </c:otherwise>
                        </c:choose>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <button onclick="window.print()">🖨️ Imprimir Extrato</button>
        <a href="/dashboard" class="btn">Voltar ao Dashboard</a>
    </div>
</div>
<jsp:include page="layoutrodape.jsp"/>
