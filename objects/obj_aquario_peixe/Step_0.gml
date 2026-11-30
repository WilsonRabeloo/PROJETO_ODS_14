// A representação visual desaparece se seu controlador deixar de existir.
if (!instance_exists(controlador))
{
    instance_destroy();
    exit;
}


//parte do movimento
/*
x += direcao * velocidade;

if (x >= limite_direito)
{
    x = limite_direito;
    direcao = -1;
    image_xscale = 1*esc;
}
else if (x <= limite_esquerdo)
{
    x = limite_esquerdo;
    direcao = 1;
    image_xscale = -1*esc;
}*/


timer--
mexer();
if hspeed!=0 image_xscale = -esc * sign(hspeed)




// Aplicar remédio ao clicar no peixe quando um medicamento estiver selecionado
// Aplicar remédio ao clicar no peixe
if (mouse_check_button_pressed(mb_left) && instance_exists(obj_aquario_ui))
{
    var _selecionado = obj_aquario_ui.remedio_selecionado;

    // Verifica se clicou no peixe
    if (_selecionado != 0 && point_distance(mouse_x, mouse_y, x, y) <= 24)
    {
        var _reducao = 0;

        // Medicamento básico
        if (_selecionado == 1 && global.estoque_remedio_1 > 0)
        {
            _reducao = 10;
        }

        // Medicamento avançado
        else if (_selecionado == 2 && global.estoque_remedio_2 > 0)
        {
            _reducao = 25;
        }

        // Aplica somente se o medicamento for válido
        if (_reducao > 0)
        {
            if (aquario_aplicar_medicamento(controlador, _reducao))
            {
                // Desconta do estoque correspondente
                if (_selecionado == 1)
                {
                    global.estoque_remedio_1 -= 1;
                }
                else if (_selecionado == 2)
                {
                    global.estoque_remedio_2 -= 1;
                }

                // Limpa a seleção
                obj_aquario_ui.remedio_selecionado = 0;
            }
        }
    }
}