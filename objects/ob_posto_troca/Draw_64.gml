
draw_set_font(fnt_teste)

if (perto && !menu_aberto) {
    draw_set_halign(fa_center);
    draw_set_color(c_black);
    draw_text(display_get_gui_width() / 2 + 2, display_get_gui_height() - 58, "aperte (E) para negociar");
    draw_set_colour(c_white);
    
    draw_text(display_get_gui_width() / 2, display_get_gui_height() - 60, "aperte (E) para negociar");
    draw_set_halign(fa_left);
}

if (menu_aberto) {
    var _px = (display_get_gui_width() - painel_w) / 2;
    var _py = (display_get_gui_height() - painel_h) / 2;
    var _meio = _px + painel_w / 2;

    draw_set_alpha(0.9);
    draw_set_color(c_black);
    draw_rectangle(_px, _py, _px + painel_w, _py + painel_h, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_rectangle(_px, _py, _px + painel_w, _py + painel_h, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(aba == 0 ? c_yellow : c_white);
    draw_text((_px + _meio) / 2, _py + 20, "Vender sucata");
    draw_set_color(aba == 1 ? c_yellow : c_white);
    draw_text((_meio + _px + painel_w) / 2, _py + 20, "Medicamentos");
    draw_set_color(c_white);
    draw_line(_px, _py + 40, _px + painel_w, _py + 40);
    draw_set_halign(fa_left);

    if (aba == 0) {
        if (array_length(lista_sucata) == 0) {
            draw_text(_px + 20, _py + 60, "Você não tem sucata para vender.");
        }
        for (var i = 0; i < min(array_length(lista_sucata), 6); i++) {
            var _s = lista_sucata[i];
            var _ly = _py + 50 + i * linha_h;
            draw_sprite_stretched(_s.item.sprite, 0, _px + 14, _ly + 2, 40, 40);
            draw_text(_px + 64, _ly + 24, _s.item.nome);
            draw_set_halign(fa_right);
            draw_text(_px + painel_w - 14, _ly + 24, string(_s.item.valor));
            draw_set_halign(fa_left);
        }
    } else {
         var _meds = posto_listar_medicamentos();
 
         for (var i = 0; i < array_length(_meds); i++) {
         var _m = _meds[i];
         var _ly = _py + 50 + i * linha_h;
 
         // Nome do medicamento
         draw_set_color(c_white);
         draw_text(_px + 20, _ly + linha_h / 2, _m.nome);
 
         // Preço
         draw_set_halign(fa_right);
         draw_text(
             _px + painel_w - 14,
             _ly + linha_h / 2,
             "$" + string(_m.preco)
         );
 
         draw_set_halign(fa_left);
     }
    }

    
      draw_set_halign(fa_center);
      draw_set_valign(fa_middle);
      
      // Dinheiro disponível
      draw_set_color(c_yellow);
      draw_text(
          _px + painel_w / 2,
          _py + painel_h - 48,
          "Dinheiro: $" + string(global.dinheiro)
      );
      
      // Instrução para sair
      draw_set_color(c_gray);
      draw_text(
          _px + painel_w / 2,
          _py + painel_h - 20,
          "Aperte E para sair"
      );
}

      draw_set_halign(-1);
      draw_set_valign(-1);

draw_set_font(-1);