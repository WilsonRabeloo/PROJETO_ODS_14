var _barco = instance_nearest(x, y, obj_barco);
perto = (_barco != noone) && (point_distance(x, y, _barco.x, _barco.y) <= raio_interacao);

if (perto && keyboard_check_pressed(ord("E"))) {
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
        for (var i = 0; i < array_length(lista_sucata); i++) {
            var _ly = _py + 50 + i * linha_h;
            if (point_in_rectangle(_mx, _my, _px + 10, _ly, _px + painel_w - 10, _ly + linha_h - 4)) {
                var _s = lista_sucata[i];
                sel_indice = _s.indice;
                sel_id = _s.id;

                dialogo_pergunta(
                    "Vender " + _s.item.nome + " por " + string(_s.item.valor) + "?",
                    method(id, function() {
                        posto_vender_sucata(sel_indice, sel_id);
                        lista_sucata = posto_montar_lista();
                    })
                );
                break;
            }
        }
    }
}