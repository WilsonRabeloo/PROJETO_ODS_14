// Diminui o tempo da mensagem de aviso na tela
if (timer_feedback > 0) {
    timer_feedback--;
    if (timer_feedback <= 0) {
        mensagem_feedback = "";
    }
}

// Detecta clique esquerdo do mouse na barra inferior (coordenadas GUI)
if (mouse_check_button_pressed(mb_left)) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    var _largura_btn = 290;
    var _altura_btn = 64;
    var _espaco = 20;
    var _y1 = _gui_h - _altura_btn - 20;
    var _y2 = _y1 + _altura_btn;

    var _total_w = (_largura_btn * 2) + _espaco;
    var _x1_btn1 = (_gui_w - _total_w) * 0.5;
    var _x2_btn1 = _x1_btn1 + _largura_btn;

    var _x1_btn2 = _x2_btn1 + _espaco;
    var _x2_btn2 = _x1_btn2 + _largura_btn;

    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    // Clique no Botao 1 (Remedio Basico)
    if (point_in_rectangle(_mx, _my, _x1_btn1, _y1, _x2_btn1, _y2)) {
        if (global.estoque_remedio_1 > 0) {
            remedio_selecionado = (remedio_selecionado == 1) ? 0 : 1;
        } else {
            mensagem_feedback = "Sem Remedio Basico no estoque!";
            timer_feedback = 90;
        }
    }

    // Clique no Botao 2 (Remedio Avancado)
    if (point_in_rectangle(_mx, _my, _x1_btn2, _y1, _x2_btn2, _y2)) {
        if (global.estoque_remedio_2 > 0) {
            remedio_selecionado = (remedio_selecionado == 2) ? 0 : 2;
        } else {
            mensagem_feedback = "Sem Remedio Avancado no estoque!";
            timer_feedback = 90;
        }
    }
}

if keyboard_check_pressed(ord("Q")) room_goto(Room1);