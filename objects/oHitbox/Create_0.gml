image_alpha = 0;

persistent = true;
//CHARACTER RESET
frame = 0;
scale = 1;

keybind = [
	//MOVEMENT KEYS
	"W", "A", "S", "D",
	//ABILITY KEYS
	"E", "Q"
];

//MOVEMENT RESET
xspeed = 0;
yspeed = 0;
air = 0;
dir = 1;
last = 1;

//MOVEMENT SET VARIABLES
grav = 1.5;
jump = 8;
smulti = 5;
resistance = 0.8;

//ARRAYS OF INFO
collidable = [oCollide];
walk_frames = ["0","1","2","3","2","1","0","4","5","6","5","4"];

//Costuming functions
function set_frame(){
	image_xscale = dir;
	fix_collisions(8);
	if xspeed == 0 and yspeed == 0
	{
		frame = 0;
	}
}
