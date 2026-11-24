function hint_draw(hint, hint_y, target_y){
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
	
	hint_y = lerp(hint_y, target_y, 0.1);
	
	draw_sprite(hint, 0, 20, hint_y);
	
	return hint_y;
}