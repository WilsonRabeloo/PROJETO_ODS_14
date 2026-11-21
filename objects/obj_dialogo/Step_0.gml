var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var by = yy + altura - 50;

if (mouse_check_button_pressed(mb_left))
{
    // JANELA DE AVISO
    if (tipo == "aviso")
    {
        if (point_in_rectangle(
            mx, my,
            xx + 125, by,
            xx + 295, by + 35
        ))
        {
            instance_destroy();
            exit;
        }
    }
    else
    {
        // JANELA DE PERGUNTA

        // SIM
        if (point_in_rectangle(
            mx, my,
            xx + 20, by,
            xx + 190, by + 35
        ))
        {
            var _callback = callback;
            var _dados = dados;

            instance_destroy();

            _callback(true, _dados);
            exit;
        }

        // NÃO
        if (point_in_rectangle(
            mx, my,
            xx + 230, by,
            xx + 400, by + 35
        ))
        {
            var _callback = callback;
            var _dados = dados;

            instance_destroy();

            _callback(false, _dados);
            exit;
        }
    }
}