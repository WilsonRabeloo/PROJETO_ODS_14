


vel = 4
frame_ondas = 0;

velx = 0
vely = 0

cima = 0
baixo = 0 
esq = 0
dir =0

alp_exc = 0
timer_ativar = game_get_speed(gamespeed_fps) * 5
timer_fisgar = game_get_speed(gamespeed_fps) * irandom_range(10,40)

pode_pesca = false

conteceno = false




global.podemexe = true

bagulho = noone
    

var _layer = layer_tilemap_get_id("tl_chao");
colisoes = [_layer];



inputs = function(){
  
    if global.podemexe{  
        
         cima = keyboard_check(ord("W"));
         baixo = keyboard_check(ord("S"));
         esq = keyboard_check(ord("A"));
         dir = keyboard_check(ord("D"));
    }
    
}


aplica_vel = function(){
    
    if global.podemexe{
       vely = (baixo-cima)*vel;
       velx = (dir-esq)*vel;
    }
    else{
        
       vely = 0
       velx = 0
        
        
    }
    
    //move_and_collide(
}

mover = function(){
    
    move_and_collide(velx,vely,colisoes)
    //move_and_collide(v,vely,colisoes)
    
    
    
}

troca_lados = function(){
    
    
    var _v1, _v2
    _v1 = baixo-cima
    _v2 = dir-esq
    
    if _v1=1 and _v2 = 0 image_index=0
    if _v1=1 and _v2 = 1 image_index=1
    if _v1=0 and _v2 = 1 image_index=2
    if _v1=-1 and _v2 = 1 image_index=3
    if _v1=-1 and _v2 = 0 image_index=4
    if _v1=-1 and _v2 = -1 image_index=5
    if _v1=0 and _v2 = -1 image_index=6
    if _v1=1 and _v2 = -1 image_index=7
    
    
}

ondas = instance_create_depth(x, y, depth + 1, obj_ondas);
ondas.barco = id;

pescaria = function(){
    
    if bagulho == noone{
        
        if keyboard_check_pressed(ord("R")) and pode_pesca == true{
            
            global.podemexe = false
            var lado
            var _cam = view_camera[0];
            var _meio = camera_get_view_x(_cam) + camera_get_view_width(_cam) / 2;

            lado = (x < _meio) ? -1 : 1;
           // if x>
            
            
           bagulho = instance_create_depth(x-128*lado,y+64,depth,obj_pesca) 
           bagulho.x =  x-128*lado
           bagulho.y =  y+64
            
        }
        
        
        
    } else{
        
        if bagulho.points>300{
            
            global.podemexe = true;
            
            if inventario_adicionar(bagulho.item)
            {
               dialogo_aviso("item/peixe obtido!");
            }
            else
            {
               dialogo_aviso("Inventário cheio!");
            }
            
            
            instance_destroy(bagulho);
            bagulho = noone
            conteceno = 0
            //show_message("pabens ganho pexe");
            
        }
        
        
        
    }
    
}

fisgar = function()
{
     if (inventario_peso() >= global.peso_maximo)
    {
        alp_exc = 0;
        pode_pesca = false;

        return;
    }
    
    
    if timer_fisgar>0 and conteceno == false and !global.menu_aberto {
        
        timer_fisgar--
        
    }
    
    if timer_fisgar<=0{
        
        conteceno = true
        alp_exc = 1
        timer_ativar--
        pode_pesca = true
        
        if keyboard_check_pressed(ord("R")){
            
            //pescaria()
            timer_fisgar = game_get_speed(gamespeed_fps) * irandom_range(10,35)
            timer_ativar =  game_get_speed(gamespeed_fps) * 4
            alp_exc = 0
            
            
        }
        
        if  timer_ativar<0{
            
            timer_fisgar = game_get_speed(gamespeed_fps) * irandom_range(10,35)
            timer_ativar =  game_get_speed(gamespeed_fps) * 4
            alp_exc = 0
            conteceno = 0
            
            
        }
        
        
        
        
        
    }
    
    
    
    
}

teste = function(){
    
    if (inventario_peso()>=global.peso_maximo){
    
    draw_set_halign(fa_center) 
    draw_set_valign(fa_middle)

    draw_set_font(fnt_teste);
    draw_set_colour(c_black);
    
    draw_text_transformed(x-1,y-65,"a carga está cheia, nada será fisgado",0.5,0.5,0);
    draw_set_color(c_white);
    draw_text_transformed(x,y-64,"a carga está cheia, nada será fisgado",0.5,0.5,0);
    draw_set_font(-1); 
    draw_set_halign(-1) 
    draw_set_valign(-1)
    
}
    
    
    
}

