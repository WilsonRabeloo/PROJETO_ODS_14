if (!variable_global_exists("posto_aberto")) global.posto_aberto = false;
if (!variable_global_exists("dinheiro")) global.dinheiro = 0;
if (!variable_global_exists("remedio_basico")) global.remedio_basico = 0;
if (!variable_global_exists("remedio_avancado")) global.remedio_avancado = 0;

menu_aberto = false;
aba = 0;                
raio_interacao = 120;
perto = false;
lista_sucata = [];
sel_indice = -1;
sel_id = "";

painel_w = 520;
painel_h = 360;
linha_h  = 48;
depth = 200000;