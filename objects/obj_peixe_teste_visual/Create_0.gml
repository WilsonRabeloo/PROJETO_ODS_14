// Cria um controlador de peixe provisorio so para este teste
// (Na versao final, a Pessoa A passara o controlador real da lista global.aquario)
controle = instance_create_layer(0, 0, layer, obj_controlador_peixe, { pxe: "peixe_azul" });

// Define a sprite do peixe automaticamente
if (instance_exists(controle) && !is_undefined(controle.peixe)) {
    sprite_index = controle.peixe.sprite;
}

// Aumenta um pouco o tamanho para ficar facil de clicar no teste
image_xscale = 2;
image_yscale = 2;

// Variavel interna para controlar o piscar verde
pisca_tempo = 0;