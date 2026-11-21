//global.inventario = [];


global.inventario = ["peixe_vermelho","antena","pc"];
global.aquario = []
global.peso_maximo = 50;

global.pontos_limpeza = 0
global.meta = 50

global.menu_aberto = false;
global.jogo_concluido = false;
ativou = false;

aba = 0;

// Posição e dimensões do menu
menu_x = 30;
menu_y = 30;
menu_largura = 380;
menu_altura = 340;

altura_item = 36;

mover_para_aquario = function(_i){
    
    if array_length(global.aquario)<5{
        
        
        
        var px = instance_create_layer(x,y,layer,obj_controlador_peixe,{pxe : _i});
        
        
        array_push(global.aquario,px);
        
        
        return true
        
        
    }
    return false
    
    
    
}


//function aquario_liberar(_indice)
//{
    //// Verifica se o índice é válido
    //if (_indice < 0 || _indice >= array_length(global.aquario))
        //return false;
//
    //var controle = global.aquario[_indice];
//
    //// Verifica se o controlador ainda existe
    //if (!instance_exists(controle))
        //return false;
//
    //// O peixe ainda está em recuperação
    //if (controle.timer > 0)
        //return false;
//
    //// Destrói o controlador persistente
    //with (controle)
    //{
        //instance_destroy();
    //}
//
    //// Remove sua referência do array
    //array_delete(global.aquario, _indice, 1);
//
    //return true;
//}