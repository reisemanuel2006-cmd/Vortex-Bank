<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="layouttopo.jsp"></jsp:include>
	<div class="row">
		<div class="card">
			<h1>Lista de Contas</h1>
			<table>
				<thead>
					<tr>
						<th>Codígo</th>
						<th>RA</th>
						<th>Nome</th>
						<th>E-mail</th>
						<th class="ocultar">Alterar</th>
						<th class="ocultar">Excluir</th>
					</tr>	
				</thead>
				<tbody>
					<c:forEach items="${listaConta}" var="conta">
						<tr>
							<td>${conta.getCodigo()}</td>
							<td>${conta.getRa()}</td>
							<td>${conta.getNome()}</td>
							<td>${conta.getEmail()}</td>
							<td class="ocultar">
								<a href="/alterarconta?codigo=${conta.getCodigo()}">Alterar</a>
							</td>
							<td>
								<a href="/excluirconta?codigo=${conta.getCodigo()}"
   								onclick="return confirm('Deseja realmente excluir essa conta ${conta.getNome()}?');">
   									Excluir
								</a>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
			<button onclick="window.print()">Imprimir</button>
		</div>
	</div>
<jsp:include page="layoutrodape.jsp"></jsp:include>
