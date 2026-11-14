
vel = 4
frame_ondas = 0;

velx = 0
vely = 0

cima = 0
baixo = 0 
esq = 0
dir =0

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
    
    vely = (baixo-cima)*vel;
    velx = (dir-esq)*vel;
    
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
    
    if bagulho = noone{
        
        if keyboard_check_pressed(ord("R")){
            
            global.podemexe = false
            var lado
            var _cam = view_camera[0];
            var _meio = camera_get_view_x(_cam) + camera_get_view_width(_cam) / 2;

            lado = (x < _meio) ? -1 : 1;
           // if x>
            
            
           bagulho = instance_create_depth(x-128*lado,y+64,depth,obj_pesca)
            
            
        }
        
        
        
    } else{
        
        if bagulho.points>300{
            
            global.podemexe = true;
            instance_destroy(bagulho);
            bagulho = noone
            show_message("pabens ganho pexe");
            
        }
        
        
        
    }
    
    
    
    
}