// Dimensões
largura = 420;
altura = 160;

// Posição centralizada na GUI
xx = (display_get_gui_width() - largura) / 2;
yy = (display_get_gui_height() - altura) / 2;

// Variáveis recebidas pela função
//mensagem = noone
//callback = noone

// Desenha na frente dos outros objetos
depth = 100000;

//show_message(layer)


// Tipo padrão: pergunta
if (!variable_instance_exists(id, "tipo"))
{
    tipo = "pergunta";
}