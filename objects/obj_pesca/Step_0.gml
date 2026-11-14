bloco.x = x;
coisa.x = x;

bloco.y = clamp(bloco.y, y-108,y-2)
coisa.y = clamp(coisa.y, y-108,y-2)

subir_pontos()
show_debug_message(points);