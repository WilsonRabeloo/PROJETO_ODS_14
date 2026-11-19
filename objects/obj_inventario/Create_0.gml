//global.inventario = [];

global.inventario = ["peixe_amarelo","antena","pc"];
global.aquario = []
global.peso_maximo = 50;

global.menu_aberto = false;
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
        
        
        array_push(global.aquario,_i);
        
        
        return true
        
        
    }
    return false
    
    
    
}