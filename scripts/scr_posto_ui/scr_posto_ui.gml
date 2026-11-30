function posto_montar_lista() {
    var _lista = [];
    for (var i = 0; i < array_length(global.inventario); i++) {
        var _id = global.inventario[i];
        var _item = obter_item(_id);
        if (_item.tipo == "sucata") {
            array_push(_lista, { indice: i, id: _id, item: _item });
        }
    }
    return _lista;
}

// Deixar pra Lucas 
function posto_vender_sucata(_indice, _id) {
    if (_indice < 0 || _indice >= array_length(global.inventario))
        return false;

    if (global.inventario[_indice] != _id)
        return false;

    var _item = obter_item(_id);
    if (is_undefined(_item) || _item.tipo != "sucata")
        return false;

    if (!inventario_remover(_indice))
        return false;

    global.dinheiro += _item.valor;
    adicionar_pontos_limpeza(_item.valor);

    return true;
}

function posto_listar_medicamentos() {
    return [
        { tipo: "basico",   nome: "Medicamento Básico",   preco: 10, reducao: 10 },
        { tipo: "avancado", nome: "Medicamento Avançado", preco: 20, reducao: 25 }
    ];
}

function posto_comprar_remedio(_tipo) {
    var _meds = posto_listar_medicamentos();
    var _med = undefined;

    for (var i = 0; i < array_length(_meds); i++) {
        if (_meds[i].tipo == _tipo) {
            _med = _meds[i];
            break;
        }
    }

    if (is_undefined(_med))
        return false;

    if (!variable_global_exists("dinheiro") || global.dinheiro < _med.preco)
        return false;

    global.dinheiro -= _med.preco;

    if (_tipo == "basico") {
        global.estoque_remedio_1 += 1;
        return true;
    }

    if (_tipo == "avancado") {
        global.estoque_remedio_2 += 1;
        return true;
    }

    return false;
}