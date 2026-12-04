<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"
language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
    <meta charset="UTF-8">
    <title>${not empty pessoa ? 'Editar Pessoa' : 'Cadastro de Pessoas'} - JSTL</title>
    </head>
    <body>
        <h2>${not empty pessoa ? 'Editar Pessoa' : 'Cadastro de Pessoas'}</h2>
        <c:if test='${not empty erro}'>
            <p style='color: red;'><c:out value='${erro}'/></p>
        </c:if>

        <c:if test="${msg == 'duplicado'}">
            <p style='color: red;' >Email duplicado</p>
        </c:if>

        <form method="POST" action="pessoa" accept-charset="UTF-8">
            <!-- Campo oculto: vazio no cadastro; preenchido com o ID do banco na edição -->
            <input type="hidden" name="id" value="${pessoa.id}">
            <label for="nome">Nome:</label><br>
            <input type="text" id="nome" name="nome" value="${msg == 'duplicado' && empty pessoa ? nome : pessoa.nome}" ><br><br>
            <label for="telefone">Telefone:</label><br>
            <input type="text" id="telefone" name="telefone" value="${ msg == 'duplicado' && empty pessoa ? telefone : pessoa.telefone}" required><br><br>
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email" value="${msg == 'duplicado' && empty pessoa ? email : pessoa.email }"
            required><br><br>
            <label for="cidade">Cidade:</label><br>
            <select id="cidade" name="cidadeId">
            <option value="">Selecione uma cidade...</option>
            <c:forEach var="c" items="${listaCidades}">
            <c:choose>
                <c:when test="${msg == 'duplicado' && empty pessoa }">
                    <option value="${c.id}" ${cidadeId == c.id ? 'selected' : ''}>
                    <c:out value="${c.nome}" /> (<c:out value="${c.estado.sigla}" />)
                    </option>
                </c:when>
                <c:otherwise>
                    <option value="${c.id}" ${pessoa.cidade.id == c.id ? 'selected' : ''}>
                    <c:out value="${c.nome}" /> (<c:out value="${c.estado.sigla}" />)
                    </option>
                </c:otherwise>
             </c:choose>
            </c:forEach>
            </select><br><br>
            <!-- mudança do botao para edicao ou para cadastrp-->
            <button type="submit" name="acao" value="salvar">${not empty pessoa ? 'Atualizar' : 'Cadastrar'}</button>

            <!-- Constrói a URL de listar -->

            <c:url var="urlListar" value="pessoa">
                <c:param name="acao" value="listar" />
            </c:url>
            <a href="${urlListar}">Cancelar</a>
        </form>
    </body>
</html>
