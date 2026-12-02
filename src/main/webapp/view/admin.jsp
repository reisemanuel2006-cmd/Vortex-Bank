<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="layouttopo.jsp"/>
<div class="row">
    <div class="card">
        <h1>👨‍💼 Área Administrativa - Vortex Bank</h1>
        <h2>Lista de Todos os Clientes</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>CPF</th>
                    <th>Email</th>
                    <th>Agência</th>
                    <th>Conta</th>
                    <th>Saldo</th>
                    <th>Ações</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${clientes}" var="cliente">
                    <tr>
                        <td>${cliente.id}</td>
                        <td>${cliente.nome}</td>
                        <td>${cliente.cpf}</td>
                        <td>${cliente.email}</td>
                        <td>${cliente.conta.agencia}</td>
                        <td>${cliente.conta.numero}</td>
                        <td style="text-align: right;">
                            R$ <fmt:formatNumber value="${cliente.conta.saldo}" pattern="#,##0.00"/>
                        </td>
                        <td>
                            <a href="#">Editar</a> | 
                            <a href="#" onclick="return confirm('Deseja realmente excluir este cliente?')">Excluir</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <br>
        <a href="/dashboard" class="btn">Voltar ao Dashboard</a>
    </div>
</div>
<jsp:include page="layoutrodape.jsp"/>
