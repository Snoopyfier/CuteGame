function colliding(_x, _y) {
	for (var i = 0; i < array_length(collidables); i += 1)
	{
		if place_meeting(_x, _y, collidables[i])
		{
			return 1;
		}
		else if i == array_length(collidables) - 1
		{
			return 0;
		}
	}
}

//KEYBINDS AND KEYPRESSING
function call_key(key) {
	if key == "up" {return keybind[0]}
	if key == "left" {return keybind[1]}
	if key == "down" {return keybind[2]}
	if key == "right" {return keybind[3]}
	if key == "e" {return keybind[4]}
	if key == "q" {return keybind[5]}
}

function key_press(key){
	return keyboard_check(ord(call_key(key)));
}

function hspe(_speed){
	return (key_press("right") - key_press("left")) * _speed
}

function vspe(_speed){
	if air < 4
	{
		return  (0 - key_press("up")) * _speed;
	}
	return 0;
}

//OVERALL MOVE
function move(){
	//set x speed
	xspeed += hspe(smulti); xspeed *= calres(); 
	
	//set y speed
	yspeed += vspe(jump) + grav;
	
	temp = abs(xspeed) + abs(yspeed);
	repeat temp
	{
		if colliding(x + xspeed / temp, y) == 0 {x += xspeed / temp;}
		else {xspeed = 0;}
		
		if colliding(x, y + yspeed / temp) == 0 {y += yspeed / temp;}
		else {yspeed = 0;}
	}
	
	if colliding(x, y + 1) {air = 0}
	else {air += 1}
}

