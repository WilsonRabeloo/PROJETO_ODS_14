velv = 0.2
velv_max = 2

subir = function(){
    
    if keyboard_check(ord("G")){
        
        y-=2;
        velv=0.2
        
    }
    
}

place_gambiarra = function(_x=x,_y=y,obj){
    
    
    if place_meeting(_x,_y,_obj){
        
        return true;
        
    }
    
    
}