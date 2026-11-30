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
if (!instance_exists(obj_dialogo) && !(variable_global_exists("posto_aberto") && global.posto_aberto) && keyboard_check_pressed(ord("I")))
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

            if point_in_rectangle(
                mx, my,
                menu_x + 5, yy,
                menu_x + menu_largura - 5, yy + altura_item
            )
            {
                var item = obter_item(global.inventario[i]);

                if item.tipo == "peixe"
                {
                    // Informações que o diálogo vai receber
                    var dados = {
                        indice: i,
                        id_item: item.id,
                        inventario: id
                    };

                    dialogo_pergunta(
                        "Deseja transferir este peixe para o aquário?",

                        function(_resposta, _d)
                        {
                            if (!_resposta) return;

                            if (!instance_exists(_d.inventario))
                                return;

                            // Confere se o item ainda existe
                            if (_d.indice >= array_length(global.inventario))
                                return;

                            if (global.inventario[_d.indice] != _d.id_item)
                                return;

                            // Tenta transferir
                            if (_d.inventario.mover_para_aquario(_d.id_item))
                            {
                                array_delete(
                                    global.inventario,
                                    _d.indice,
                                    1
                                );

                                dialogo_aviso("Peixe transferido!");
                            }
                            else
                            {
                                // Segunda pergunta
                                dialogo_pergunta(
                                    "Aquário cheio! Deseja soltar o peixe?",

                                    function(_soltar, _d2)
                                    {
                                        if (!_soltar) return;

                                        if (_d2.indice >= array_length(global.inventario))
                                            return;

                                        if (global.inventario[_d2.indice] != _d2.id_item)
                                            return;

                                        array_delete(
                                            global.inventario,
                                            _d2.indice,
                                            1
                                        );

                                        dialogo_aviso("Peixe libertado!");
                                    },

                                    _d // Repassa os dados para a segunda pergunta
                                );
                            }
                        },

                        dados // Passa os dados para a primeira pergunta
                    );
                }
                else
                {
                    dialogo_aviso(
                        "Isto é lixo, pode ser trocado por dinheiro e pontos de limpeza"
                    );
                }

                break;
            }
        }
    }
}

// Interação com os peixes do aquário
// Interação com os peixes do aquário
if (global.menu_aberto && aba == 1)
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (mouse_check_button_pressed(mb_left))
    {
        for (var i = 0; i < array_length(global.aquario); i++)
        {
            var yy = menu_y + 70 + i * altura_item;

            if (point_in_rectangle(
                mx, my,
                menu_x + 5, yy,
                menu_x + menu_largura - 5, yy + altura_item
            ))
            {
                var controle = global.aquario[i];

                if (!instance_exists(controle))
                    break;

                // Peixe ainda em recuperação
                if (controle.timer > 0)
                {
                    dialogo_aviso("Esse peixe ainda está se recuperando!");
                }
                else
                {
                    // Guarda as informações para o callback
                    var dados = {
                        indice: i,
                        controlador: controle
                    };

                    dialogo_pergunta(
                        "Esse peixe está recuperado! Deseja devolvê-lo ao rio?",

                        function(_resposta, _d)
                        {
                            if (!_resposta)
                                return;

                            // Verifica se a posição ainda existe
                            if (_d.indice >= array_length(global.aquario))
                                return;

                            // Confere se é o mesmo controlador
                            if (global.aquario[_d.indice] != _d.controlador)
                                return;

                            // Libera o peixe
                            if (aquario_liberar(_d.indice))
                            {
                                dialogo_aviso("Peixe devolvido ao rio!");
                            }
                        },

                        dados
                    );
                }

                break;
            }
        }
    }
}
   

if (global.pontos_limpeza >= global.meta
    && !global.jogo_concluido && !ativou)
{
    global.jogo_concluido = true;
    ativou = true

    dialogo_pergunta(
        "Parabéns! Você alcançou a meta de limpeza do rio!",
        function(_resposta) {}
    );
} 