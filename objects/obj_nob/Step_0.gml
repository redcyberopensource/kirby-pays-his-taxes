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
	break;
	
	case 1:
		//Slash
		can_hurt = false;
		sprite_index = spr_nob_stap
		hsp = -image_xscale*7
	break;
}