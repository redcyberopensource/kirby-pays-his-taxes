function get_ability_stars(){
	switch (global.powerup)
	{
		case 1:
			instance_create_depth(x, y, 0, obj_star_fire)
		break;
		
		case 2:
			instance_create_depth(x, y, 0, obj_star_cutter)
		break;
		
		case 3:
			instance_create_depth(x, y, 0, obj_star_bomb)
		break;
		
		case 4:
			instance_create_depth(x, y, 0, obj_star_sword)
		break;
		
		case 5:
			instance_create_depth(x, y, 0, obj_star_wheel)
		break;
		
		case 6:
			instance_create_depth(x, y, 0, obj_star_ninja)
		break;
		
		case 7:
			instance_create_depth(x, y, 0, obj_star_v)
		break;
		
		case 8:
			instance_create_depth(x, y, 0, obj_star_smash)
		break;
		
		case 9:
			instance_create_depth(x, y, 0, obj_kirb_ufo_empty)
		break;
		
		case 10:
			instance_create_depth(x, y, 0, obj_star_fighter)
		break;
	}
}