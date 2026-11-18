criar_bloco = function(){
    
    bloco = instance_create_depth(x,y,depth+1,obj_vara)
    
    
}

criar_bloco()

randomise()
item = choose("peixe_azul","peixe_vermelho","antena","pc","saco","peixe_amarelo");
item_aq = obter_item(item)


criar_coisa_pescada = function (){
    
    
    coisa = instance_create_depth(x,y-54,depth-1,obj_pescado)
    coisa.sprite_index = item_aq.sprite;
    
}

criar_coisa_pescada();


points = 0



subir_pontos = function() {
    var _coisa = coisa;

    with (bloco) {
        if (place_meeting(x, y, _coisa)) {
            other.points += 0.5;
        }
    }
};

