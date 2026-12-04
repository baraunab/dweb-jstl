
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

        <form method='GET' action='pessoa'>
            <label type='text' id='busca' name='busca' value=''>Buscar</label>
            <input type='text' name='busca'  value='' placeholder='Digite algo...'></input>
            <button type='submit'>Pesquisar</button>

            <label for="cidade">Cidade:</label>
            <select name="cidadeFiltro">
            <option value="">Selecione uma cidade...</option>
            <c:forEach var="c" items="${listaCidades}">
                <option value="${c.id}" ${cidadeFiltro == c.id ? 'selected' : ''}>
                <c:out value="${c.nome}" /> (<c:out value="${c.estado.sigla}" />)
                </option>
            </c:forEach>
            </select>
        </form>

        <c:choose>
            <c:when test="${param.msg == 'salvo'}">
                <p>Edição salva</p>
            </c:when>
            <c:when test="${param.msg == 'deletado'}">
                <p>Dado removida</p>
            </c:when>
            <c:when test="${param.msg == 'cadastrado'}">
                <p>Cadastro criado</p>
            </c:when>
        </c:choose>

        <!-- Verifica se a lista está vazia antes de desenhar a tabela -->
        <c:choose>
            <c:when test="${listaPessoas.size() == 0}">
                <h3>Base vazia</h3>
            </c:when>
            <c:otherwise>
                <c:choose>
                    <c:when test="${listaPessoas.size() == 1}">
                        <h3><c:out value="${listaPessoas.size()}"/> pessoa cadastrada</h3>
                    </c:when>
                    <c:when test="${listaPessoas.size() > 1}">
                        <h3><c:out value="${listaPessoas.size()}"/> pessoas cadastradas</h3>
                    </c:when>
                </c:choose>

                <table border="1" cellpadding="5">
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Telefone</th>
                        <th>Email</th>
                        <th>Cidade</th>
                        <th>Estado</th>
                        <th>Região</th>
                        <th>País</th>
                        <th>Ações</th>
                    </tr>
                    <!-- adição do varStatus -->
                    <c:forEach var="p" items="${listaPessoas}" varStatus="status">

                        <c:if test="${cidadeFiltro == p.cidade.id  || cidadeFiltro == '' || cidadeFiltro == null}">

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
                                <!-- c:out protege a página contra ataques XSS -->
                                <td><c:out value="${p.nome}" /></td>
                                <td><c:out value="${p.telefone}" /></td>
                                <td><c:out value="${p.email}" /></td>
                                <td><c:out value="${not empty p.cidade ? p.cidade.nome : '-'}" /></td>
                                <td><c:out value="${not empty p.cidade.estado ? p.cidade.estado.sigla : '-'}" /></td>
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
                                <td><c:out value="${not empty p.cidade.estado.pais ? p.cidade.estado.pais.nome : '-'}" /></td>
                                <td>
                                    <!-- Constrói a URL de edição -->
                                    <c:url var="urlEditar" value="pessoa">
                                        <c:param name="acao" value="editar" />
                                        <c:param name="id" value="${p.id}" />
                                    </c:url>

                                    <!-- Constrói a URL de remoção -->
                                    <c:url var="urlRemover" value="pessoa">
                                        <c:param name="acao" value="remover" />
                                        <c:param name="id" value="${p.id}" />
                                    </c:url>

                                    <!-- Constrói a URL de detalhe -->
                                    <c:url var="urlDetalhe" value="pessoa">
                                        <c:param name="acao" value="detalhe" />
                                        <c:param name="id" value="${p.id}" />
                                    </c:url>

                                    <a href="${urlEditar}">Editar</a> |
                                    <a href="${urlRemover}" onclick="return confirm('Deseja realmente excluir${p.nome}?');">Remover</a> |
                                    <a href="${urlDetalhe}">Detalhe</a>
                                </td>
                            </tr>
                        </c:if>
                    </c:forEach>
                </table>
            </c:otherwise>
        </c:choose>
        <br>

        <!-- Constrói a URL de cadastro -->
        <c:url var="urlCadastrar" value="pessoa">
            <c:param name="acao" value="cadastrar" />
        </c:url>
        <a href="${urlCadastrar}">Cadastrar Nova Pessoa</a>
    </body>
</html>
