if (keyboard_check_pressed(ord("R")) || gamepad_button_check_pressed(0, gp_face4))
{
	room_goto(global.hub_room)
	if (global.lives <= 0)
	{
		global.lives = 3
		global.hp = 6;
	}
}
else if (keyboard_check_pressed(ord("X")) || gamepad_button_check_pressed(0, gp_face2))
{
	room_goto(rm_menu)
}