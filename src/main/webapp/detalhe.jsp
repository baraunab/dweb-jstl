<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"
language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Detalhes</title>
</head>
    <body>
        <h2>Detalhes de ${pessoa.nome}</h2>
        <p><strong>Nome:</strong> ${pessoa.nome}</p>
        <p><strong>Telefone:</strong> ${pessoa.telefone}</p>
        <p><strong>E-mail:</strong> ${pessoa.email}</p>
        <!-- Operador ternário e 'empty' para tratar cidade nula com segurança -->
        <p><strong>Cidade:</strong> ${pessoa.cidade.nome}</p>
        <p><strong>Estado:</strong> ${not empty pessoa.cidade.estado ? pessoa.cidade.estado.nome : '-'}</p>
        <!-- adição do país -->
        <p><strong>País:</strong> ${not empty pessoa.cidade.estado.pais ? pessoa.cidade.estado.pais.nome : '-'}</p>

        <!-- Constrói a URL da página principal -->
        <c:url var="urlVoltar" value="pessoa">
             <c:param name="acao" value="listar" />
        </c:url>
        <a href="${urlVoltar}">Voltar para lista</a>
    </body>
</html>