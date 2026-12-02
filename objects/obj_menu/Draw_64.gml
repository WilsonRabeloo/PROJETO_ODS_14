
draw_set_font(fnt_teste_1)

var texto = "SeaWash";

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

draw_set_color(c_black)
draw_text(display_get_gui_width() / 2, display_get_gui_height() / 2, texto);
draw_set_color(c_white)
draw_text(display_get_gui_width() / 2 - 3, display_get_gui_height() / 2 +3, texto);


draw_set_font(fnt_teste)

draw_text(display_get_gui_width() / 2, display_get_gui_height() / 2 + 50, "aperte enter para iniciar");

draw_set_font(-1)