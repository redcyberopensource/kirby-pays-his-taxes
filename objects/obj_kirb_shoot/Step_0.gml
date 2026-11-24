var key_left = keyboard_check(vk_left) || gamepad_button_check(0, gp_padl);
var key_right = keyboard_check(vk_right) || gamepad_button_check(0, gp_padr);
var key_up = keyboard_check(vk_up) || gamepad_button_check(0, gp_padu);
var key_down = keyboard_check(vk_down) || gamepad_button_check(0, gp_padd);
var key_action = keyboard_check_pressed(ord("Z")) || gamepad_button_check_pressed(0, gp_face1);

if (key_left)
{
	hspeed = -5
}
else if (key_right)
{
	hspeed = 5
}
else
{
	hspeed = 0
}

if (key_up)
{
	vspeed = -5
}
else if (key_down)
{
	vspeed = 5
}
else
{
	vspeed = 0
}

if (key_action)
{
	instance_create_depth(x, y, -2, obj_star_projectile)
}

if (global.hp < 1)
{
	instance_create_depth(x, y, -1, obj_kirb_die)
	instance_destroy()
}

//G A M E     O V E R
if (global.lives < 0)
{
	room_goto(rm_game_over)
}

if (global.hp > 6)
{
	global.hp = 6
}