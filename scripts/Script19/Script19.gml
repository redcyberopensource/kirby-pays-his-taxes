function game_over(){
	switch global.hub_room
	{
		case rm_hub_1:
			room_goto(rm_game_over)
		break;
		
		case rm_hub_b1:
			instance_create_depth(0, 0, -999, obj_game_over_b1);
		break;
	}
}