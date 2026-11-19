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
    global.menu_aberto = !global.menu_aberto;
    global.podemexe = !global.podemexe
}

// Interação com as abas
if global.menu_aberto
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


// Interação com os itens do inventário
if global.menu_aberto and aba == 0
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if mouse_check_button_pressed(mb_left)
    {
        for (var i = 0; i < array_length(global.inventario); i++)
        {
            var yy = menu_y + 70 + i * altura_item;

            if point_in_rectangle(mx, my,
                menu_x + 5, yy,
                menu_x + menu_largura - 5, yy + altura_item)
            {
                var item = obter_item(global.inventario[i]);

                if item.tipo == "peixe"
                {
                    var _q = show_question("isto é um peixe, gostaria de transferi-lo para o aquário para ser tratado?");
                    
                    if _q{
                        
                        if mover_para_aquario(item.id)
                       {
                           array_delete(global.inventario, i, 1);
                           show_message("Peixe transferido!");
                       }
                       else
                       {
                           var _t = show_question("o aquario está cheio, gostaria de soltar o peixe para liberar espaço?")
                            if _t{
                                
                                
                                array_delete(global.inventario,i,1)
                                show_message("peixe libertado!")
                                
                                
                            }
                            else{
                                
                               show_message("peixe continua no inventario!")
                                 
                            }
                           //show_message("Aquário cheio!");
                       }
                        
                        
                    }
                    //show_message("Issé pexe");
                    
                }
                else
                {
                    show_message("Isto é lixo, pode ser trocado por dinheiro e pontos de limpeza");
                }

                break;
            }
        }
    }
}
    