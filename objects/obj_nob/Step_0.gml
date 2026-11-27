image_angle += rotate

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
		image_angle = 0;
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
		vsp = -5;
		rotate = 12;
		hsp = -image_xscale*10
		if (alarm[1] < 0) alarm[1] = 30
	break;
}