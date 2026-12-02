/* =========================================================
   CREFAL Fonoaudiologia - JavaScript do site
   1. Menu do celular
   2. Perguntas frequentes (abrir / fechar)
   3. Animação ao rolar a página
   4. Validação do formulário de contato
   5. Máscara do telefone
   6. Aviso de mensagem enviada
   7. Ano atual no rodapé
   ========================================================= */


/* ---------- 1. Menu do celular ---------- */
const botaoMenu = document.getElementById("botaoMenu");
const menu = document.getElementById("menu");

if (botaoMenu) {
  botaoMenu.addEventListener("click", function () {
    menu.classList.toggle("aberto");
    botaoMenu.classList.toggle("aberto");
  });
}

// no celular, fecha o menu depois de clicar em um link
const linksMenu = document.querySelectorAll(".menu a");

linksMenu.forEach(function (link) {
  link.addEventListener("click", function () {
    menu.classList.remove("aberto");
    botaoMenu.classList.remove("aberto");
  });
});

// marca no menu a seção que está aparecendo na tela
const secoes = document.querySelectorAll("main section[id]");

const observaSecao = new IntersectionObserver(function (entradas) {
  entradas.forEach(function (entrada) {
    if (entrada.isIntersecting) {
      linksMenu.forEach(function (link) {
        link.classList.toggle("ativo", link.getAttribute("href") === "#" + entrada.target.id);
      });
    }
  });
}, { rootMargin: "-45% 0px -50% 0px" });

secoes.forEach(function (secao) {
  observaSecao.observe(secao);
});


// sombra no cabeçalho quando a página rola
const cabecalho = document.getElementById("cabecalho");

window.addEventListener("scroll", function () {
  if (window.scrollY > 10) {
    cabecalho.classList.add("rolou");
  } else {
    cabecalho.classList.remove("rolou");
  }
});


/* ---------- 2. Perguntas frequentes ---------- */
const perguntas = document.querySelectorAll(".faq-pergunta");

perguntas.forEach(function (pergunta) {
  pergunta.addEventListener("click", function () {
    const item = pergunta.parentElement;
    const resposta = item.querySelector(".faq-resposta");

    // se já estiver aberta, fecha
    if (item.classList.contains("aberto")) {
      item.classList.remove("aberto");
      resposta.style.maxHeight = null;
    } else {
      item.classList.add("aberto");
      resposta.style.maxHeight = resposta.scrollHeight + "px";
    }
  });
});


/* ---------- 3. Animação ao rolar a página ---------- */
const elementos = document.querySelectorAll(".revelar");

const observador = new IntersectionObserver(function (entradas) {
  entradas.forEach(function (entrada) {
    if (entrada.isIntersecting) {
      entrada.target.classList.add("visivel");
      observador.unobserve(entrada.target);
    }
  });
}, { threshold: 0.15 });

elementos.forEach(function (el) {
  observador.observe(el);
});


/* ---------- 4. Validação do formulário ---------- */
const form = document.getElementById("formContato");

// mostra a mensagem de erro embaixo do campo
function mostrarErro(campo, texto) {
  const div = campo.parentElement;
  div.classList.add("invalido");
  div.querySelector(".msg-erro").textContent = texto;
}

// limpa o erro do campo
function limparErro(campo) {
  const div = campo.parentElement;
  div.classList.remove("invalido");
  div.querySelector(".msg-erro").textContent = "";
}

function validarFormulario() {
  const nome = document.getElementById("nome");
  const email = document.getElementById("email");
  const telefone = document.getElementById("telefone");
  const assunto = document.getElementById("assunto");
  const mensagem = document.getElementById("mensagem");

  const formatoEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  let valido = true;

  // Nome: obrigatório, pelo menos 3 letras
  if (nome.value.trim().length < 3) {
    mostrarErro(nome, "Informe seu nome (mínimo 3 letras).");
    valido = false;
  } else {
    limparErro(nome);
  }

  // E-mail: obrigatório e no formato certo
  if (!formatoEmail.test(email.value.trim())) {
    mostrarErro(email, "Informe um e-mail válido.");
    valido = false;
  } else {
    limparErro(email);
  }

  // Telefone: opcional, mas se preencher precisa ter 10 ou 11 números
  const numeros = telefone.value.replace(/\D/g, "");
  if (numeros.length > 0 && numeros.length < 10) {
    mostrarErro(telefone, "Telefone incompleto.");
    valido = false;
  } else {
    limparErro(telefone);
  }

  // Assunto: obrigatório
  if (assunto.value === "") {
    mostrarErro(assunto, "Selecione um assunto.");
    valido = false;
  } else {
    limparErro(assunto);
  }

  // Mensagem: obrigatória, pelo menos 10 caracteres
  if (mensagem.value.trim().length < 10) {
    mostrarErro(mensagem, "Escreva uma mensagem (mínimo 10 caracteres).");
    valido = false;
  } else {
    limparErro(mensagem);
  }

  return valido;
}

if (form) {
  form.addEventListener("submit", function (evento) {
    // se tiver erro, não envia para o grava.jsp
    if (!validarFormulario()) {
      evento.preventDefault();
      return;
    }

    // se o site foi aberto direto do arquivo (C:\...), o Tomcat não roda o JSP
    if (window.location.protocol === "file:") {
      evento.preventDefault();
      const avisoForm = document.getElementById("aviso");
      avisoForm.textContent = "Para gravar no banco, abra o site pelo Tomcat: http://localhost:8080/crefal/";
      avisoForm.className = "aviso falha";
    }
  });
}


/* ---------- 5. Máscara do telefone: (11) 98910-1544 ---------- */
const campoTelefone = document.getElementById("telefone");

if (campoTelefone) {
  campoTelefone.addEventListener("input", function () {
    let v = campoTelefone.value.replace(/\D/g, "").slice(0, 11);

    if (v.length > 10) {
      v = v.replace(/^(\d{2})(\d{5})(\d{0,4})/, "($1) $2-$3");
    } else if (v.length > 6) {
      v = v.replace(/^(\d{2})(\d{4})(\d{0,4})/, "($1) $2-$3");
    } else if (v.length > 2) {
      v = v.replace(/^(\d{2})(\d{0,5})/, "($1) $2");
    } else if (v.length > 0) {
      v = v.replace(/^(\d{0,2})/, "($1");
    }

    campoTelefone.value = v;
  });
}


/* ---------- 6. Aviso depois de enviar ---------- */
// O grava.jsp volta para index.html?status=ok#contato (ou status=erro)
const aviso = document.getElementById("aviso");

if (aviso) {
  const parametros = new URLSearchParams(window.location.search);
  const status = parametros.get("status");

  if (status === "ok") {
    aviso.textContent = "Mensagem enviada com sucesso! Em breve entraremos em contato.";
    aviso.classList.add("sucesso");
  } else if (status === "erro") {
    aviso.textContent = "Não foi possível enviar sua mensagem. Tente novamente.";
    aviso.classList.add("falha");
  }
}


/* ---------- 7. Ano atual no rodapé ---------- */
const ano = document.getElementById("ano");
if (ano) {
  ano.textContent = new Date().getFullYear();
}
