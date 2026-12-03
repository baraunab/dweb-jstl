package edu.ifam.tads.dweb.servlet;
import edu.ifam.tads.dweb.dao.PessoaDAO;
import edu.ifam.tads.dweb.model.Pessoa;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class PessoaServlet extends HttpServlet {
    private PessoaDAO pessoaDAO = new PessoaDAO();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
	
	          //mudança do id de pessoa com cidade_id = null  
            Pessoa pessoa = pessoaDAO.buscarPorId(4);
            req.setAttribute("pessoaDestaque", pessoa);
            req.setAttribute("tituloPagina", "Perfil da Pessoa");
            req.getRequestDispatcher("detalhe.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Erro ao acessar o banco de dados",
                    e);
        }
    }
}
