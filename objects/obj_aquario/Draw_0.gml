// Moldura da água e enfeites discretos nos cantos.
draw_set_alpha(0.8);
draw_set_color(make_color_rgb(24, 65, 82));
draw_rectangle(0, 0, room_width, 28, false);
draw_rectangle(0, room_height - 28, room_width, room_height, false);
draw_rectangle(0, 0, 28, room_height, false);
draw_rectangle(room_width - 28, 0, room_width, room_height, false);

draw_set_alpha(1);
draw_set_color(make_color_rgb(112, 214, 222));
draw_rectangle(30, 30, room_width - 30, room_height - 30, true);

draw_sprite_ext(spr_rock, 0, 62, room_height - 55, 1, 1, 0, c_white, 1);
draw_sprite_ext(spr_rock, 0, room_width - 62, room_height - 55, 1, 1, 0, c_white, 1);

draw_set_color(c_white);
draw_set_alpha(1);
