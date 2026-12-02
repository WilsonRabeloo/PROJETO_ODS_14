
    global.inventario = [];
    global.aquario = [];

    global.peso_maximo = 50;
    global.pontos_limpeza = 0;
    global.meta = 50;

    global.menu_aberto = false;
    global.dialogo_bloqueio = false;
    global.jogo_concluido = false;


    global.estoque_remedio_1 = 3;
    global.estoque_remedio_2 = 2;
    if (!variable_global_exists("dinheiro")) global.dinheiro = 0;
    if (!variable_global_exists("remedio_basico")) global.remedio_basico = 0;
    if (!variable_global_exists("remedio_avancado")) global.remedio_avancado = 0;


global.inicia_musica = true