// O halo verde pisca enquanto o timer original do controlador está ativo.
if (instance_exists(controlador) && controlador.timer > 0
    && ((current_time div 300) mod 2 == 0))
{
    draw_set_alpha(0.35);
    draw_set_color(c_lime);
    draw_circle(x, y, 45, false);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale,
    image_angle, c_white, image_alpha);
draw_set_font(fnt_teste);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);

if (controlador.timer > 0)
{
    draw_set_color(c_lime);
    draw_text(x, y - 20, string(ceil(controlador.timer / game_get_speed(gamespeed_fps))) + "S");
}
else
{
    draw_set_color(c_aqua);
    draw_text(x, y - 20, "Recuperado");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
