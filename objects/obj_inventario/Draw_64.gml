if !global.menu_aberto exit;

draw_set_font(fnt_teste)

// Fundo do menu
//draw_set_color(c_black);
draw_set_colour(c_orange)
draw_set_alpha(0.85);

draw_rectangle(
    menu_x,
    menu_y,
    menu_x + menu_largura,
    menu_y + menu_altura,
    false
);

draw_set_alpha(1);

// Abas
draw_set_color(aba == 0 ? c_gray : c_dkgray);

draw_rectangle(
    menu_x, menu_y,
    menu_x + menu_largura/2, menu_y + 35,
    false
);

draw_set_color(aba == 1 ? c_gray : c_dkgray);

draw_rectangle(
    menu_x + menu_largura/2, menu_y,
    menu_x + menu_largura, menu_y + 35,
    false
);

// Textos das abas
draw_set_color(c_white);

draw_text(menu_x + 10, menu_y + 8, "Inventário");
draw_text(menu_x + menu_largura/2 + 10,
          menu_y + 8, "Aquário");

// Conteúdo da aba inventário
if aba == 0
{
    var peso_total = 0;

    for (var i = 0; i < array_length(global.inventario); i++)
    {
        var item = obter_item(global.inventario[i]);

        peso_total += item.peso;

        var yy = menu_y + 70 + i * altura_item;
        
        //isso é algo
        var mx = device_mouse_x_to_gui(0);
        var my = device_mouse_y_to_gui(0);

       if point_in_rectangle(mx, my,
           menu_x + 5, yy,
           menu_x + menu_largura - 5, yy + altura_item)
       {
           draw_set_color(c_white);
           draw_set_alpha(0.25);
       
           draw_rectangle(
               menu_x + 5, yy,
               menu_x + menu_largura - 5, yy + altura_item,
               false
           );
       
           draw_set_alpha(1);
           draw_set_color(c_white);
       }
        

        // Sprite
        draw_sprite_stretched(
            item.sprite, 0,
            menu_x + 10, yy,
            28, 28
        );

        // Nome
        draw_text(
            menu_x + 50,
            yy + 6,
            item.nome
        );

        // Peso
        draw_text(
            menu_x + menu_largura - 60,
            yy + 6,
            string(item.peso) + " kg"
        );
    }

    // Peso total do inventário
    draw_text(
        menu_x + 10,
        menu_y + 45,
        "Peso: " + string(peso_total)
        + " / " + string(global.peso_maximo)
        + " kg"
    );

    if array_length(global.inventario) == 0
    {
        draw_text(menu_x + 10, menu_y + 80,
                  "Inventário vazio");
    }
}

// Conteúdo da aba aquário
if aba == 1
{
    
        // Conteúdo da aba aquário
    
        draw_text(
            menu_x + 10,
            menu_y + 45,
            "Aquário: " + string(array_length(global.aquario)) + " / 5"
        );
    
        for (var i = 0; i < array_length(global.aquario); i++)
        {
            var controle = global.aquario[i];
    
            if !instance_exists(controle) continue;
    
            var item = controle.peixe;
    
            var yy = menu_y + 70 + i * altura_item;
            
            
            // Destaca o peixe quando o mouse passa por cima
           var mx = device_mouse_x_to_gui(0);
           var my = device_mouse_y_to_gui(0);
           
           if point_in_rectangle(
               mx, my,
               menu_x + 5, yy,
               menu_x + menu_largura - 5, yy + altura_item
           )
           {
               draw_set_color(c_white);
               draw_set_alpha(0.25);
           
               draw_rectangle(
                   menu_x + 5, yy,
                   menu_x + menu_largura - 5, yy + altura_item,
                   false
               );
           
               draw_set_alpha(1);
               draw_set_color(c_white);
           }
    
            var segundos = ceil(
                controle.timer / game_get_speed(gamespeed_fps)
            );
    
            // Sprite
            draw_sprite_stretched(
                item.sprite, 0,
                menu_x + 10, yy,
                28, 28
            );
    
            // Nome
            draw_text(
                menu_x + 50,
                yy + 6,
                item.nome
            );
    
            // Tempo de recuperação
            if controle.timer > 0
            {
                draw_text(
                    menu_x + menu_largura - 95,
                    yy + 6,
                    string(segundos) + " s"
                );
            }
            else
            {
                draw_set_color(c_lime);
    
                draw_text(
                    menu_x + menu_largura - 95,
                    yy + 6,
                    "Recuperado"
                );
    
                draw_set_color(c_white);
            }
        }
    
        if array_length(global.aquario) == 0
        {
            draw_text(
                menu_x + 10,
                menu_y + 80,
                "Aquário vazio"
            );
        }
}


draw_set_color(c_white);
draw_set_alpha(1);


draw_set_color(c_black);
draw_set_halign(fa_center);

draw_text(
    (display_get_gui_width() / 2)-2,
    17,
    "Meta: " + string(global.pontos_limpeza)
    + "/" + string(global.meta)
);

draw_set_color(c_white);

draw_text(
    display_get_gui_width() / 2,
    15,
    "Meta: " + string(global.pontos_limpeza)
    + "/" + string(global.meta)
);

draw_set_halign(fa_left);

draw_set_font(-1);