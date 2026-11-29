if (state = 3)
{
	var ball = instance_create_depth(x, y, 0, obj_nob_ball)
	with ball
	{
		move_towards_point(obj_kirb.x, obj_kirb.y, 6)
	}
}