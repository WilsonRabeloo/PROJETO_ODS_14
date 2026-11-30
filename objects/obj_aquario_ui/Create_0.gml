// Medicamento selecionado (0 = nenhum, 1 = basico, 2 = avancado)
remedio_selecionado = 0;

// Estoque provisorio isolado (ate alinhar com a dupla de vendas)
//global.estoque_remedio_1 = 3; // Basico (-10s)
//global.estoque_remedio_2 = 2; // Avancado (-25s)

// Configuracao dos 2 medicamentos
remedios = [
    { nome: "Remedio Basico", segundos: 10 },
    { nome: "Remedio Avancado", segundos: 25 }
];

// Mensagem curta de aviso na tela
mensagem_feedback = "";
timer_feedback = 0;