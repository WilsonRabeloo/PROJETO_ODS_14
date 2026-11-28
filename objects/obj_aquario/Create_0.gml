// Cria apenas representações visuais para os controladores já existentes.
if (!variable_global_exists("aquario") || !is_array(global.aquario)) exit;

var _controles = [];
var _limite = min(array_length(global.aquario), 5);

for (var i = 0; i < _limite; i++)
{
    var _controle = global.aquario[i];

    if (!instance_exists(_controle)) continue;
    if (_controle.object_index != obj_controlador_peixe) continue;
    if (!is_struct(_controle.peixe)) continue;
    if (!variable_struct_exists(_controle.peixe, "sprite")) continue;
    if (!sprite_exists(_controle.peixe.sprite)) continue;

    var _repetido = false;
    for (var j = 0; j < array_length(_controles); j++)
    {
        if (_controles[j] == _controle)
        {
            _repetido = true;
            break;
        }
    }

    if (!_repetido) array_push(_controles, _controle);
}

var _total = array_length(_controles);
var _esquerda = 72;
var _direita = room_width - 72;
var _topo = 96;
var _base = room_height - 96;

for (var i = 0; i < _total; i++)
{
    var _x = _esquerda + ((_direita - _esquerda) * (i + 1) / (_total + 1));
    var _y = _topo + ((_base - _topo) * (i + 1) / (_total + 1));
    var _visual = instance_create_layer(_x, _y, "Peixes", obj_aquario_peixe);

    _visual.controlador = _controles[i];
    _visual.sprite_index = _controles[i].peixe.sprite;
    _visual.limite_esquerdo = _esquerda;
    _visual.limite_direito = _direita;
    _visual.direcao = (i mod 2 == 0) ? 1 : -1;
    _visual.velocidade = 1.2 + (i mod 3) * 0.2;
    _visual.image_xscale = _visual.direcao;
}
