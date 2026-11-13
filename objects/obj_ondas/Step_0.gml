if (instance_exists(barco)) {
    x = barco.x;
    y = barco.y + 8;

    // Mantém as ondas atrás do barco
    depth = barco.depth + 1;
} else {
    instance_destroy();
}