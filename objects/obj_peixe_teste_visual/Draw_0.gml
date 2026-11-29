if (!instance_exists(controle)) exit;

// 1. Define a cor do peixe (pisca verde a cada 15 frames se contaminado)
if (controle.timer > 0) {
    var _verde = ((pisca_tempo div 15) mod 2 == 0);
    image_blend = _verde ? c_lime : c_white;
} else {
    image_blend = c_white;
}

// Desenha o peixe na tela
draw_self();

// 2. Desenha o tempo restante ou "Recuperado" acima do peixe
var _fps = game_get_speed(gamespeed_fps);
var _segundos_restantes = ceil(controle.timer / _fps);

draw_set_font(fnt_teste);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);

var _texto_y = bbox_top - 10;

if (_segundos_restantes > 0) {
    draw_set_color(c_lime);
    draw_text(x, _texto_y, string(_segundos_restantes) + "s");
} else {
    draw_set_color(c_aqua);
    draw_text(x, _texto_y, "Recuperado");
}

// Restaura o padrao de desenho
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);