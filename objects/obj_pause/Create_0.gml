pause_surf = -1
pause_surf_buffer = -1

if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

paused = false;

res_w = 640;
res_h = 480;

sillouette = spr_kirby_normal_sillouette

pause_text[0] = "KIRBY"
pause_text[1] = "eldrich horror being"
pause_text[2] = "kirby kirby kirby kirby kirby kirby"
pause_text[3] = ""
pause_text[4] = ""
pause_text[5] = ""
pause_text[6] = ""

list = spr_list_normal

sprite = noone

page = 0;
