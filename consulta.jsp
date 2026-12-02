<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*, java.text.SimpleDateFormat" %>
<%!
    // Troca os caracteres especiais para exibir o texto com segurança no HTML
    String limpar(String texto) {
        if (texto == null) {
            return "";
        }
        return texto.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Mensagens recebidas | CREFAL</title>
  <link rel="icon" href="img/icone.jpg" type="image/jpeg">
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="css/estilo.css?v=4">
</head>
<body>

  <header class="cabecalho">
    <div class="container">
      <a href="index.html" class="logo">
        <span class="logo-balao"></span>
        <span>
          <span class="logo-nome">Crefal</span>
          <span class="logo-sub">Fonoaudiologia</span>
        </span>
      </a>
      <a href="index.html" class="botao botao-claro">Voltar ao site</a>
    </div>
  </header>

  <main class="secao">
    <div class="container">
      <div class="secao-titulo">
        <span class="etiqueta">Área interna</span>
        <h2>Mensagens recebidas</h2>
        <p>Contatos enviados pelo formulário do site e gravados no banco de dados.</p>
      </div>

      <div class="tabela-wrap">
        <table>
          <tr>
            <th>#</th>
            <th>Data</th>
            <th>Nome</th>
            <th>E-mail</th>
            <th>Telefone</th>
            <th>Assunto</th>
            <th>Mensagem</th>
          </tr>
<%
    //Criar as variaveis para acessar o banco de dados
    String database = "crefal";
    String endereco = "jdbc:mysql://localhost:3306/" + database + "?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    String usuario  = "root";
    String senha    = "";
    String driver   = "com.mysql.jdbc.Driver";

    SimpleDateFormat formato = new SimpleDateFormat("dd/MM/yyyy HH:mm");
    int total = 0;

    try {
        Class.forName(driver);
        Connection conexao = DriverManager.getConnection(endereco, usuario, senha);

        //Comando para CONSULTAR as mensagens, da mais nova para a mais antiga
        String sql = "SELECT * FROM contatos ORDER BY data_envio DESC";
        PreparedStatement stm = conexao.prepareStatement(sql);
        ResultSet dados = stm.executeQuery();

        //Percorre cada linha da tabela e monta uma linha no HTML
        while (dados.next()) {
            total = total + 1;
%>
          <tr>
            <td><%= dados.getInt("id_contato") %></td>
            <td><%= formato.format(dados.getTimestamp("data_envio")) %></td>
            <td><%= limpar(dados.getString("nome")) %></td>
            <td><%= limpar(dados.getString("email")) %></td>
            <td><%= limpar(dados.getString("telefone")) %></td>
            <td><%= limpar(dados.getString("assunto")) %></td>
            <td><%= limpar(dados.getString("mensagem")) %></td>
          </tr>
<%
        }

        dados.close();
        stm.close();
        conexao.close();

        if (total == 0) {
            out.print("<tr><td colspan='7'>Nenhuma mensagem recebida ainda.</td></tr>");
        }

    } catch (Exception erro) {
        out.print("<tr><td colspan='7'>Erro ao consultar o banco de dados: " + limpar(erro.getMessage()) + "</td></tr>");
    }
%>
        </table>
      </div>

      <p style="margin-top: 20px; color: var(--texto-suave);">Total de mensagens: <strong><%= total %></strong></p>
    </div>
  </main>

</body>
</html>
