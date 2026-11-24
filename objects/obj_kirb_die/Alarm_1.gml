instance_create_depth(0, 0, 0, obj_music)
if (global.lives > 0) 
{
	room_restart()
	global.hp = 6
	global.lives--
}
else
{
	game_over()
}