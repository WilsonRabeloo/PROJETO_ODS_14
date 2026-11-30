

function obter_item(_id) {
    switch (_id) {
        case "peixe_azul":
            return {
                id: "peixe_azul",
                nome: "Peixe Azul",
                tipo: "peixe",
                valor: 10,
                tempo_tratamento: 30,
                sprite: spr_peixe2,
                peso: 3
            };

        case "peixe_vermelho":
            return {
                id: "peixe_vermelho",
                nome: "Peixe Vermelho",
                tipo: "peixe",
                valor: 10,
                tempo_tratamento: 60,
                sprite: spr_peixe1,
                peso: 4
            };
            
        case "peixe_amarelo":
            return {
                id: "peixe_amarelo",
                nome: "Peixe Amarelo",
                tipo: "peixe",
                valor: 10,
                tempo_tratamento: 120,
                sprite: spr_peixe3,
                peso: 5
            };    

        case "antena":
            return {
                id: "antena",
                nome: "Antena Parabólica",
                tipo: "sucata",
                valor: 5,
                tempo_tratamento: 0,
                sprite: spr_lixo_1,
                peso: 10
            };
            
        case "saco":
            return {
                id: "saco",
                nome: "Saco de Lixo",
                tipo: "sucata",
                valor: 5,
                tempo_tratamento: 0,
                sprite: spr_lixo2,
                peso: 5
            };    
        case "pc":
            return {
                id: "pc",
                nome: "Computador",
                tipo: "sucata",
                valor: 5,
                tempo_tratamento: 0,
                sprite: spr_lixo3,
                peso: 5
            };    
    }

    return undefined;
}


function inventario_peso()
{
    var total = 0;

    for (var i = 0; i < array_length(global.inventario); i++)
    {
        var _b = obter_item(global.inventario[i])
        total += _b.peso;
    }

    return total;
}


function inventario_adicionar(_id)
{
    var item = obter_item(_id);

    if is_undefined(item) return false;

    if inventario_peso() + item.peso > global.peso_maximo
    {
        return false;
    }

    array_push(global.inventario, _id);

    return true;
}

function inventario_remover(_indice)
{
    if (_indice < 0 || _indice >= array_length(global.inventario))
        return false;

    array_delete(global.inventario, _indice, 1);

    return true;
}

function consumir_remedio(_tipo)
{
    if (_tipo == "basico")
    {
        if (!variable_global_exists("remedio_basico") || global.remedio_basico <= 0)
            return false;

        global.remedio_basico -= 1;
        return true;
    }

    if (_tipo == "avancado")
    {
        if (!variable_global_exists("remedio_avancado") || global.remedio_avancado <= 0)
            return false;

        global.remedio_avancado -= 1;
        return true;
    }

    return false;
}

function adicionar_pontos_limpeza(_quantidade)
{
    if (_quantidade <= 0)
        return false;

    global.pontos_limpeza += _quantidade;

    return true;
}

function aquario_liberar(_indice)
{
    if (_indice < 0 || _indice >= array_length(global.aquario))
        return false;

    var controle = global.aquario[_indice];

    if (!instance_exists(controle))
        return false;

    if (controle.timer > 0)
        return false;

    // Pontuação pela recuperação do peixe
    adicionar_pontos_limpeza(10);

    // Destrói o controlador
    with (controle)
    {
        instance_destroy();
    }

    // Remove do aquário
    array_delete(global.aquario, _indice, 1);

    return true;
}

function aquario_aplicar_medicamento(_controle, _segundos)
{
    if (!instance_exists(_controle))
        return false;

    if (_controle.timer <= 0)
        return false;

    var _frames_reducao = game_get_speed(gamespeed_fps) * _segundos;
    _controle.timer = max(0, _controle.timer - _frames_reducao);

    return true;
}