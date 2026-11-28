// A representação visual desaparece se seu controlador deixar de existir.
if (!instance_exists(controlador))
{
    instance_destroy();
    exit;
}

x += direcao * velocidade;

if (x >= limite_direito)
{
    x = limite_direito;
    direcao = -1;
    image_xscale = -1;
}
else if (x <= limite_esquerdo)
{
    x = limite_esquerdo;
    direcao = 1;
    image_xscale = 1;
}
