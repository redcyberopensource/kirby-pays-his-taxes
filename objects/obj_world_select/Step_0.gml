var key_left = keyboard_check_pressed(vk_left) || gamepad_button_check_pressed(0, gp_padl);
var key_right = keyboard_check_pressed(vk_right) || gamepad_button_check_pressed(0, gp_padr);
var key_up = keyboard_check_pressed(vk_up) || gamepad_button_check_pressed(0, gp_padu);
var key_down = keyboard_check_pressed(vk_down) || gamepad_button_check_pressed(0, gp_padd);
var key_accept = keyboard_check_pressed(ord("Z")) || gamepad_button_check_pressed(0, gp_face1);

if instance_exists(obj_game_hud)
{
	instance_destroy(obj_game_hud)
}
if instance_exists(obj_pause)
{
	instance_destroy(obj_pause)
}

ang_radius +=3
kirb_y = ystart+lengthdir_y(15,ang_radius);


kirb_x = lerp(kirb_x, target_x, 0.3); 

if (key_right) && (current_number < max_numbers)
{
	current_number += 1
	target_x += 51
}

if (key_left) && (current_number > 0)
{
	current_number -= 1
	target_x -= 51
}

if (key_down) && (section = 0)
{
	section = 1;
	number_sprite = spr_world_select_numbers_bonus;
}

if (key_up) && (section = 1)
{
	section = 0;
	number_sprite = spr_world_select_numbers;
}

if (key_accept)
{
	switch (current_number)
	{
		case 0:
			if (section = 0)
			{
				room_goto(rm_hub_1)
			}
			else if (section = 1)
			{
				room_goto(rm_hub_b1)
			}
		break;
	}
}