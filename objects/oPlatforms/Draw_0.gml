depth = 0
draw_self()
depth = -1
for (i = 0; i < 1000; i += 1){
	
if place_meeting(x, y - i, oHitbox){
	draw_sprite_ext(sPlayer,oHitbox.frame, oHitbox.x, oHitbox.y + 224 + i * 2, oHitbox.dir, -1, 0, c_white, 0.4)
	return;
}

}