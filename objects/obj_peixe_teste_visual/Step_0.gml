if (!instance_exists(controle)) exit;

// Avanca o contador da piscada verde enquanto contaminado
if (controle.timer > 0) {
    pisca_tempo++;
} else {
    pisca_tempo = 0;
}

// Detecta clique esquerdo do mouse em cima deste peixe
if (mouse_check_button_pressed(mb_left)) {
    if (position_meeting(mouse_x, mouse_y, id)) {
        var _ui = instance_find(obj_aquario_ui, 0);

        if (instance_exists(_ui)) {
            if (_ui.remedio_selecionado == 0) {
                _ui.mensagem_feedback = "Selecione um medicamento abaixo primeiro!";
                _ui.timer_feedback = 90;
            }
            else if (controle.timer <= 0) {
                _ui.mensagem_feedback = "Este peixe ja esta recuperado!";
                _ui.timer_feedback = 90;
            }
            else {
                var _indice_rem = _ui.remedio_selecionado - 1;
                var _segundos = _ui.remedios[_indice_rem].segundos;

                if (aquario_aplicar_medicamento(controle, _segundos)) {
                    // Desconta do estoque provisorio
                    if (_ui.remedio_selecionado == 1) {
                        _ui.global.estoque_remedio_1 = max(0, _ui.global.estoque_remedio_1 - 1);
                    } else if (_ui.remedio_selecionado == 2) {
                        _ui.global.estoque_remedio_2 = max(0, _ui.global.estoque_remedio_2 - 1);
                    }

                    // Desmarca a selecao apos aplicar
                    _ui.remedio_selecionado = 0;
                    _ui.mensagem_feedback = "Medicamento aplicado (-" + string(_segundos) + "s)!";
                    _ui.timer_feedback = 90;
                }
            }
        }
    }
}