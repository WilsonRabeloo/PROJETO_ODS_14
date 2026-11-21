function dialogo_pergunta(_mensagem, _callback, _dados = undefined)
{
    if (instance_exists(obj_dialogo))
        return false;

    global.dialogo_bloqueio = true;

    instance_create_depth(
        0, 0, 100000,
        obj_dialogo,
        {
            mensagem: _mensagem,
            callback: _callback,
            dados: _dados
        }
    );

    return true;
}


function dialogo_aviso(_mensagem)
{
    if (instance_exists(obj_dialogo))
        return false;

    global.dialogo_bloqueio = true;

    instance_create_depth(
        0, 0,
        100000,
        obj_dialogo,
        {
            mensagem: _mensagem,
            tipo: "aviso",
            callback: undefined,
            dados: undefined
        }
    );

    return true;
}