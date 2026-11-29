// A representação visual desaparece se seu controlador deixar de existir.
if (!instance_exists(controlador))
{
    instance_destroy();
    exit;
}

x += direcao * velocidade;

if (x >= limite_direito)
{
    x = limite_direito;
    direcao = -1;
    image_xscale = -1;
}
else if (x <= limite_esquerdo)
{
    x = limite_esquerdo;
    direcao = 1;
    image_xscale = 1;
}

// Aplicar remédio ao clicar no peixe quando um medicamento estiver selecionado
if (mouse_check_button_pressed(mb_left) && instance_exists(obj_aquario_ui))
{
    var _selecionado = obj_aquario_ui.medicamento_selecionado;
    if (_selecionado != noone && point_distance(mouse_x, mouse_y, x, y) <= 24)
    {
        var _reducao = (_selecionado == "basico") ? 10 : 25;
        if (aquario_aplicar_medicamento(controlador, _reducao))
        {
            if (_selecionado == "basico") obj_aquario_ui.qtd_basico -= 1;
            else obj_aquario_ui.qtd_avancado -= 1;
            obj_aquario_ui.medicamento_selecionado = noone;
        }
    }
}