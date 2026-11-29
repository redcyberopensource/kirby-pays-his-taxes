angle += rotate

vsp += grv

if (place_meeting(x+hsp, y, obj_solid))
{
	while (!place_meeting(x+sign(hsp), y, obj_solid))
	{
		x += sign(hsp)
	}
	hsp = 0;
}
x += hsp

if (place_meeting(x, y+vsp, obj_solid))
{
	while (!place_meeting(x, y+vsp, obj_solid))
	{
		y += sign(vsp)
	}
	vsp = 0;
}
y += vsp

switch(state)
{
	case 0:
		//Do nothing
		hsp = 0;
		sprite_index = spr_nob_idle
		rotate = 0;
		angle = 0;
	break;
	
	case 1:
		//Slash
		can_hurt = false;
		sprite_index = spr_nob_stab
		hsp = -image_xscale*10
		if (alarm[1] < 0) alarm[1] = 50
	break;
	
	case 2:
		sprite_index = spr_nob_tpose
		can_hurt = false;
		rotate = 12;
		if (alarm[1] < 0) 
		{
			vsp = -5;
			hsp = -image_xscale*random_range(0, 10)
			alarm[1] = 50
			alarm[2] = 30
		}
	break;
	
	case 3:
		sprite_index = spr_nob_throw
		if (alarm[3] < 0) alarm[3] = 6
		if (alarm[0] < 0) alarm[0] = 50
	break;
}