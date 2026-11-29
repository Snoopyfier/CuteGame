function fix_collisions(rep){
	if colliding(x, y) == 0 {return 0;}
	for (var i = 1; i < rep; i += 1;){
		if colliding(x + i, y) == 0{x += i; return 0;}
		if colliding(x - i, y) == 0{x -= i; return 0;}
		if colliding(x, y + i) == 0{y += i; return 0;}
		if colliding(x, y - i) == 0{y -= i; return 1;}
	}

}
	

function colliding(_x, _y) {
	for (var i = 0; i < array_length(collidable); i += 1)
	{
		if place_meeting(_x, _y, collidable[i])
		{
			return 1;
		}
		else if i == array_length(collidable) - 1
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

//SLIP
function slip(){
	if colliding(x + 2, y + 1) == 0 {air = 8; xspeed -= 1}
	else if colliding(x - 2, y + 1) == 0 {air = 8; xspeed += 1}
}

function slope_or_wall(){
	for (var i = 1; i < 4; i += 1){
	if colliding(x + dir, y - i) == 0
	{
		xspeed = xspeed * 0.95;
		slip();
		upY = i;
		return i;
	}
	}
	return 0;
}

//OVERALL MOVE
function move(){
	//set x speed
	xspeed += hspe(smulti); xspeed *= resistance;
	last = dir;
	dir = sign(xspeed);
	if dir == 0 {dir = last}
	
	//set y speed
	yspeed += vspe(jump) + grav;
	
	temp = abs(xspeed) + abs(yspeed);
	repeat temp
	{
		if colliding(x + xspeed / temp, y) == 1
		{
			if slope_or_wall() > 0
				{y -= upY; x += xspeed / temp;}
				else {xspeed = 0;}
		}
		else{x += xspeed / temp;}

		
		if colliding(x, y + yspeed / temp) == 0 {y += yspeed / temp;}
		else {yspeed = 0;}
	}
	
	if colliding(x, y + 1) {air = 0}
	else {air += 1}
}

