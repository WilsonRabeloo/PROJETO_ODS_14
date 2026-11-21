// Fundo escuro atrás da janela
draw_set_color(c_black);
draw_set_alpha(0.45);
draw_set_font(fnt_teste)

draw_rectangle(
    0, 0,
    display_get_gui_width(),
    display_get_gui_height(),
    false
);

draw_set_alpha(1);

// Fundo da caixa
draw_set_color(make_color_rgb(35, 42, 47));

draw_rectangle(
    xx, yy,
    xx + largura, yy + altura,
    false
);

// Borda laranja
draw_set_color(c_orange);

draw_rectangle(
    xx, yy,
    xx + largura, yy + altura,
    true
);

// Mensagem
draw_set_color(c_white);

draw_text_ext(
    xx + 20,
    yy + 20,
    mensagem,
    20,
    largura - 40
);

// Posição dos botões
var by = yy + altura - 50;

// Mouse na GUI
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// Verifica o tipo de diálogo
if (tipo == "aviso")
{
    // Botão OK centralizado
    var hover_ok = point_in_rectangle(
        mx, my,
        xx + 125, by,
        xx + 295, by + 35
    );

    draw_set_color(hover_ok ? c_lime : c_green);

    draw_rectangle(
        xx + 125, by,
        xx + 295, by + 35,
        false
    );

    draw_set_color(c_white);
    draw_set_halign(fa_center);

    draw_text(xx + 210, by + 9, "OK");
}
else
{
    // Botão SIM
    var hover_sim = point_in_rectangle(
        mx, my,
        xx + 20, by,
        xx + 190, by + 35
    );

    draw_set_color(hover_sim ? c_lime : c_green);

    draw_rectangle(
        xx + 20, by,
        xx + 190, by + 35,
        false
    );

    // Botão NÃO
    var hover_nao = point_in_rectangle(
        mx, my,
        xx + 230, by,
        xx + 400, by + 35
    );

    draw_set_color(hover_nao ? c_red : c_maroon);

    draw_rectangle(
        xx + 230, by,
        xx + 400, by + 35,
        false
    );

    draw_set_color(c_white);
    draw_set_halign(fa_center);

    draw_text(xx + 105, by + 9, "Sim");
    draw_text(xx + 315, by + 9, "Não");
}

// Restaura configurações
draw_set_halign(fa_left);
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_font(-1)