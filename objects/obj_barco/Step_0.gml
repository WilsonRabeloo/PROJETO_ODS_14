if (variable_global_exists("posto_aberto") && global.posto_aberto) exit;

inputs()

aplica_vel()

mover()

troca_lados();

pescaria();

fisgar();

show_debug_message(timer_fisgar)
show_debug_message(timer_ativar)

if keyboard_check_pressed(ord("Q")) room_goto(RoomAquario)