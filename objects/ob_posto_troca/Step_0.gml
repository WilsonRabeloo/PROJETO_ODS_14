var _barco = instance_nearest(x, y, obj_barco);
perto = (_barco != noone) && (point_distance(x, y, _barco.x, _barco.y) <= raio_interacao);

if (perto && !global.menu_aberto && !instance_exists(obj_dialogo) && keyboard_check_pressed(ord("E"))) {
    menu_aberto = !menu_aberto;
    aba = 0;
    if (menu_aberto) lista_sucata = posto_montar_lista();
}
if (!perto) menu_aberto = false;

global.posto_aberto = menu_aberto;


if (menu_aberto && !instance_exists(obj_dialogo) && mouse_check_button_pressed(mb_left))  {
    var _px = (display_get_gui_width() - painel_w) / 2;
    var _py = (display_get_gui_height() - painel_h) / 2;
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _meio = _px + painel_w / 2;

    if (point_in_rectangle(_mx, _my, _px, _py, _meio, _py + 40)) {
        aba = 0;
        lista_sucata = posto_montar_lista();
    }
    else if (point_in_rectangle(_mx, _my, _meio, _py, _px + painel_w, _py + 40)) {
        aba = 1;
    }
    else if (aba == 0) {
        for (var i = 0; i < min(array_length(lista_sucata), 6); i++) {
            var _ly = _py + 50 + i * linha_h;
            if (point_in_rectangle(_mx, _my, _px + 10, _ly, _px + painel_w - 10, _ly + linha_h - 4)) {
                var _s = lista_sucata[i];
                var _dados = {
                    indice: _s.indice,
                    id_item: _s.id,
                    nome: _s.item.nome,
                    valor: _s.item.valor,
                    posto: id
                };

                dialogo_pergunta(
                    "Vender " + _s.item.nome + " por $" + string(_s.item.valor) + "?",
                    function(_resposta, _d) {
                        if (!_resposta) return;

                        if (posto_vender_sucata(_d.indice, _d.id_item)) {
                            if (instance_exists(_d.posto)) {
                                _d.posto.lista_sucata = posto_montar_lista();
                            }
                            dialogo_aviso("Venda realizada! +$" + string(_d.valor) + " e +" + string(_d.valor) + " pontos.");
                        }
                    },
                    _dados
                );
                break;
            }
        }
    }
    else if (aba == 1) {
        var _meds = posto_listar_medicamentos();
        for (var i = 0; i < array_length(_meds); i++) {
            var _ly = _py + 50 + i * linha_h;
            if (point_in_rectangle(_mx, _my, _px + 10, _ly, _px + painel_w - 10, _ly + linha_h - 4)) {
                var _m = _meds[i];
                if (global.dinheiro < _m.preco) {
                    dialogo_aviso("Dinheiro insuficiente! Precisa de $" + string(_m.preco) + ".");
                } else {
                    var _dados = {
                        tipo: _m.tipo,
                        nome: _m.nome,
                        preco: _m.preco
                    };

                    dialogo_pergunta(
                        "Comprar " + _m.nome + " por $" + string(_m.preco) + "?",
                        function(_resposta, _d) {
                            if (!_resposta) return;

                            if (posto_comprar_remedio(_d.tipo)) {
                                dialogo_aviso("Compra realizada: " + _d.nome + "!");
                            } else {
                                dialogo_aviso("Dinheiro insuficiente!");
                            }
                        },
                        _dados
                    );
                }
                break;
            }
        }
    }
}