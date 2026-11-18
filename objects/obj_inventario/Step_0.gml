if array_length(global.inventario)>0 and keyboard_check_pressed(ord("I"))
    {
        var _o = 0
        while _o < (array_length(global.inventario))
        {
            show_debug_message(global.inventario[_o])
            _o++
        }
        
    }

// Abre e fecha o inventário
if keyboard_check_pressed(ord("I"))
{
    menu_aberto = !menu_aberto;
}

// Interação com as abas
if menu_aberto
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if mouse_check_button_pressed(mb_left)
    {
        if point_in_rectangle(mx, my,
            menu_x, menu_y,
            menu_x + menu_largura/2, menu_y + 35)
        {
            aba = 0;
        }

        if point_in_rectangle(mx, my,
            menu_x + menu_largura/2, menu_y,
            menu_x + menu_largura, menu_y + 35)
        {
            aba = 1;
        }
    }
}
    