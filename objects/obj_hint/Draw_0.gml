draw_self();

image_blend = make_color_rgb(tint, tint, tint);
tint = lerp(120, 255, abs(image_xscale));
ang_radius += spd;

y_radius += 3;
y = ystart + lengthdir_y(7, y_radius);

image_yscale += yscale_spd;
image_alpha = max(0.001, image_alpha + alpha_spd);

image_xscale = 1;

if (place_meeting(x, y, obj_kirb))
{
    yscale_spd = 0.05;
	hint_target_y = 20;
    alpha_spd = -0.035;
	draw_hint = true;
	if (play_sound) audio_play_sound(snd_hint, 1, false);
	play_sound = false;
}
else
{
    yscale_spd = 0;
	hint_target_y = 880;
    alpha_spd = 0;
    image_yscale = 1;
    image_alpha = 1;
	play_sound = true;
}

image_xscale = dsin(ang_radius);