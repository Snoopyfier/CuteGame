depth = 0

function handle_width(){
	var _pw = sprite_get_width(sPlayer);
	if oHitbox.x + _pw/2 > x + sprite_width
	{
		return  (oHitbox.x + _pw/2) - (x + sprite_width);
	}
	if oHitbox.x - _pw/2 < x 
	{
		return (oHitbox.x - _pw/2) - x;
	}
	return 0;
}

function call_reflection(yay)
{
	_o = handle_width()
	_c = (sign(_o) * oHitbox.dir < 0);
	
	if _o == 0 
	{
		for (var i = 0; i < 400; i += yay){
			if place_meeting(x, y - i, oHitbox){		
				draw_sprite_ext(
				sPlayer,
				oHitbox.frame,
				oHitbox.x, 
				oHitbox.y + 224 + i * 2, 
				oHitbox.dir,
				-1, 0, c_white, 0.4);
				return;
			}
		}
	}
	else
	{
		for (var i = 0; i < 400; i += yay)
		{
			if place_meeting(x, y - i, oHitbox){		
				
				draw_sprite_part_ext(
				sPlayer,
				oHitbox.frame, 
				abs(_o) * _c, 
				0, 
				sprite_get_width(sPlayer) - abs(_o), sprite_get_height(sPlayer),
				oHitbox.x - sprite_get_xoffset(sPlayer)  * oHitbox.dir - _o * _c,
				oHitbox.y + 224 + i * 2 + sprite_get_yoffset(sPlayer),
				oHitbox.dir,
				-1, c_white, 0.4);
				return;
			}
			
		}
			
	}
	return 0;	
}