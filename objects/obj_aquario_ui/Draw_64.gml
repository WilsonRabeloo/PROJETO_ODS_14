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

// Configura fonte e alinhamento
draw_set_font(fnt_teste);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// --- BOTAO 1: REMEDIO BASICO ---
draw_set_color(remedio_selecionado == 1 ? c_teal : c_dkgray);
draw_rectangle(_x1_btn1, _y1, _x2_btn1, _y2, false);

draw_set_color(remedio_selecionado == 1 ? c_yellow : c_white);
draw_rectangle(_x1_btn1, _y1, _x2_btn1, _y2, true);

draw_set_color(c_white);
draw_text((_x1_btn1 + _x2_btn1) * 0.5, _y1 + 20, remedios[0].nome + " (-10s)");
draw_text((_x1_btn1 + _x2_btn1) * 0.5, _y1 + 44, "Qtd: " + string(global.estoque_remedio_1));

// --- BOTAO 2: REMEDIO AVANCADO ---
draw_set_color(remedio_selecionado == 2 ? c_teal : c_dkgray);
draw_rectangle(_x1_btn2, _y1, _x2_btn2, _y2, false);

draw_set_color(remedio_selecionado == 2 ? c_yellow : c_white);
draw_rectangle(_x1_btn2, _y1, _x2_btn2, _y2, true);

draw_set_color(c_white);
draw_text((_x1_btn2 + _x2_btn2) * 0.5, _y1 + 20, remedios[1].nome + " (-25s)");
draw_text((_x1_btn2 + _x2_btn2) * 0.5, _y1 + 44, "Qtd: " + string(global.estoque_remedio_2));

// --- MENSAGEM DE FEEDBACK ACIMA DA BARRA ---
if (mensagem_feedback != "") {
    draw_set_color(c_yellow);
    draw_text(_gui_w * 0.5, _y1 - 24, mensagem_feedback);
}

// Restaura padrao de desenho
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);