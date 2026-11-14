timer--

if timer<=0{
    
    timer = game_get_speed(gamespeed_fps)*irandom_range(1,4);
    
    if y<yorig and y> yorig-128
    { 
        velv = choose(-0.2, 0.5, 0.2, -0.5); 
    }
    else if y>= yorig{
        
        velv = choose(-0.2,-0.5)
        
    }
    else if y<= yorig-128{
        
        velv = choose(0.2,0.5)
        
    }
    
    
}

y = clamp(y, yorig - 128, yorig);

y+=velv*1.2