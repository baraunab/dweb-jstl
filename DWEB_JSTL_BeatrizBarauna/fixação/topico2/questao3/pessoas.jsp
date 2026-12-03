<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"
language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="pt-br">
    <head>
        <meta charset="UTF-8">
        <title>Gerenciamento de Pessoas - JSTL</title>
    </head>
    <body>
        <h2>Gerenciamento de Pessoas com JSTL, Servlet e MySQL</h2>
        <!-- Verifica se a lista está vazia antes de desenhar a tabela -->
        <c:choose>
            <c:when test="${empty listaPessoas}">
                <p>Nenhuma pessoa cadastrada até o momento.</p>
            </c:when>
            <c:otherwise>
                <table border="1" cellpadding="5">
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Telefone</th>
                        <th>Email</th>
                        <th>Cidade</th>
                        <th>Estado</th>
                        <th>País</th>
                        <th>Ações</th>
                    </tr>
                    <!-- adição do varStatus -->
                    <c:forEach var="p" items="${listaPessoas}" varStatus="status">
                        <!-- condição para deixar as linhas listradas -->
                        <c:choose>
                            <c:when test="${status.index % 2 == 0}">
                                <tr style="background-color: #f2f2f2;">
                            </c:when>
                            <c:otherwise>
                                <tr>
                            </c:otherwise>
                        </c:choose>
                            <td>${p.id}</td>
                            <!-- O nome teste vindo do banco de dados fica é literal, difernete do teste em negrito diretamente no html -->
                            <td><c:out value="${p.nome}" /></td>
                            <td><b>Teste<b/></td>
                            <td><c:out value="${p.telefone}" /></td>
                            <td><c:out value="${p.email}" /></td>
                            <td><c:out value="${not empty p.cidade ? p.cidade.nome : '-'}" /></td>
                            <c:choose>
                                <c:when test="${p.cidade.nome == 'Manaus'}">
                                    <td>Capital</td>
                                </c:when>
                                <c:when test="${p.cidade.nome != 'Manaus' && not empty p.cidade.nome}">
                                    <td>Interior</td>
                                </c:when>
                                <c:when test="${ empty p.cidade.nome }">
                                    <td>Indefinida</td>
                                </c:when>
                            </c:choose>
                            <td><c:out value="${not empty p.cidade ? p.cidade.nome : '-'}" /></td>
                            <td><c:out value="${not empty p.cidade.estado ?
                            p.cidade.estado.sigla : '-'}" /></td>
                            <td><c:out value="${not empty p.cidade.estado.pais
                            ? p.cidade.estado.pais.nome : '-'}" /></td>
                            <td>
                                <a href="pessoa?acao=editar&id=${p.id}">Editar</a> |
                                <a href="pessoa?acao=remover&id=${p.id}"onclick="return confirm('Deseja realmenteexcluir esta pessoa?');">Remover</a>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:otherwise>
        </c:choose>
        <br>
        <a href="pessoa?acao=cadastrar">Cadastrar Nova Pessoa</a>
    </body>
</html>

