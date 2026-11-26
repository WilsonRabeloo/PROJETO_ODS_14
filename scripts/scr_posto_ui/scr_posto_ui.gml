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
    show_debug_message("Venda solicitada: indice=" + string(_indice) + " id=" + string(_id));
}