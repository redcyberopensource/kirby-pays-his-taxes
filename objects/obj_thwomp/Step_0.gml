vsp += grv

var cam = view_camera[0];
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var cam_w = camera_get_view_width(cam);
var cam_h = camera_get_view_height(cam);

var inside_view = point_in_rectangle(x, y, cam_x, cam_y, cam_x + cam_w, cam_y + cam_h);

if (instance_exists(obj_kirb)) && (obj_kirb.y > y) && (abs(obj_kirb.x - x) < 8) && (can_fall)
{
	fall = true
	image_index = 1
	grv = 0.4
	alarm[0] = 40
}

if (place_meeting(x, y+vsp, obj_solid))
{
	while (!place_meeting(x, y+sign(vsp), obj_solid))
	{
		y += sign(vsp)
	}
	vsp = 0
	fall = false
}
y += vsp

if place_meeting(x, y-1, obj_solid)
{
	vsp = 0
	can_fall = true
}

if (place_meeting(x, y+1, obj_solid)) && (can_play_sound) && (inside_view)
{
	audio_play_sound(snd_thwomp, 0, false)
	can_play_sound = false
}