package edu.ifam.tads.dweb.dao;
import edu.ifam.tads.dweb.model.Cidade;
import edu.ifam.tads.dweb.model.Estado;
import edu.ifam.tads.dweb.model.Pessoa;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
public class CidadeDAO {
    public List<Cidade> listar() throws SQLException {
        List<Cidade> lista = new ArrayList<>();
        String sql = "SELECT c.id, c.nome, e.id AS estado_id, e.sigla AS estado_sigla " +
                "FROM cidade c " +
                "INNER JOIN estado e ON c.estado_id = e.id " +
                "ORDER BY c.nome;";

        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Estado estado = new Estado();
                estado.setId(rs.getInt("estado_id"));
                estado.setSigla(rs.getString("estado_sigla"));

                Cidade cidade = new Cidade();
                cidade.setId(rs.getInt("id"));
                cidade.setNome(rs.getString("nome"));
                cidade.setEstado(estado);
                lista.add(cidade);
            }
        }
        return lista;
    }

    public void inserir(Cidade c) throws SQLException {
        String sql = "INSERT INTO cidade (nome, estado_id) " +
                "VALUES (?, ?);";
        try (Connection conn = Conexao.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, c.getNome());
            stmt.setInt(2, 1);

            stmt.executeUpdate();
        }
    }
}