// Referência ao controlador persistente associado (definida por obj_aquario).
controlador = noone;
limite_esquerdo = 72;
limite_direito = room_width - 72;

limite_cima = 72
limite_baixo = room_height - 72
direcao = 1;
velocidade = 1;

//image_xscale = 3
//

esc = 3
image_yscale = esc
image_xscale = esc

direction = irandom(359)
speed = 1

timer = game_get_speed(gamespeed_fps)*5

mexer = function(){
    
    
    if timer<=0{
    
        direction = irandom(359)
        timer = game_get_speed(gamespeed_fps)*5
    
    }
    
    if x<limite_esquerdo or x>limite_direito or y<limite_cima or y>limite_baixo{
        
        direction = irandom(359)
        timer = game_get_speed(gamespeed_fps)*5
        
    }
}


