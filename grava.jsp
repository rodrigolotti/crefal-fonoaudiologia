<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*" %>
<%
    // =========================================================
    // grava.jsp - recebe o formulário de contato e grava no banco
    // =========================================================

    // Para gravar os acentos corretamente
    request.setCharacterEncoding("UTF-8");

    //Criar as variaveis e armazenar as informações digitadas pelo usuário
    String vnome     = request.getParameter("txtnome");
    String vemail    = request.getParameter("txtemail");
    String vtelefone = request.getParameter("txttelefone");
    String vassunto  = request.getParameter("txtassunto");
    String vmensagem = request.getParameter("txtmensagem");

    //Se a página foi aberta sem passar pelo formulário, volta para o contato
    if (vnome == null || vemail == null || vassunto == null || vmensagem == null) {
        response.sendRedirect("index.html#contato");
        return;
    }

    //Tirar os espaços do começo e do fim
    vnome     = vnome.trim();
    vemail    = vemail.trim();
    vassunto  = vassunto.trim();
    vmensagem = vmensagem.trim();
    if (vtelefone == null) {
        vtelefone = "";
    }
    vtelefone = vtelefone.trim();

    //Conferir de novo os campos obrigatórios (o JavaScript pode estar desligado)
    if (vnome.length() < 3 || !vemail.contains("@") || vassunto.equals("") || vmensagem.length() < 10) {
        response.sendRedirect("index.html?status=erro#contato");
        return;
    }

    //Criar as variaveis para acessar o banco de dados
    String database = "crefal";
    String endereco = "jdbc:mysql://localhost:3306/" + database + "?useUnicode=true&characterEncoding=UTF-8&useSSL=false";
    String usuario  = "root";
    String senha    = "";

    //Driver
    String driver = "com.mysql.jdbc.Driver";

    try {
        //Carregar o driver na memória
        Class.forName(driver);

        //Abrir a conexao com o banco de dados
        Connection conexao = DriverManager.getConnection(endereco, usuario, senha);

        //Criar o comando para INSERIR no banco de dados
        String sql = "INSERT INTO contatos (nome, email, telefone, assunto, mensagem, data_envio) VALUES (?,?,?,?,?,NOW())";

        PreparedStatement stm = conexao.prepareStatement(sql);
        //Trocar pelas informações digitadas pelo usuário
        stm.setString(1, vnome);
        stm.setString(2, vemail);
        stm.setString(3, vtelefone);
        stm.setString(4, vassunto);
        stm.setString(5, vmensagem);

        stm.execute();
        stm.close();
        conexao.close();

        //Deu certo: volta para a parte de contato mostrando "Mensagem enviada com sucesso!"
        response.sendRedirect("index.html?status=ok#contato");

    } catch (Exception erro) {
        //Deu erro: registra o motivo no log do Tomcat e avisa o usuário
        application.log("Erro ao gravar contato: " + erro.getMessage());
        response.sendRedirect("index.html?status=erro#contato");
    }
%>
