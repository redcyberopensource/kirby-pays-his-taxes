draw_sprite_stretched(spr_gameover_b1_background, 0, 0, 240-(yscale/2), 640, yscale)
yscale += 3;

if (yscale >= 158)
{
	yscale= 158
}

draw_set_alpha(alpha)

alpha += alpha_spd

draw_sprite(spr_gameover_b1, 0, 320, 240)

draw_set_halign(fa_center);
draw_set_font(fnt_text_1);
draw_set_color(c_white);

draw_text(320, 330, "Press R to Restart")

draw_set_alpha(1);