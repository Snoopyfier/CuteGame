persistent = true;
//CHARACTER RESET
frame = 0;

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

//MOVEMENT SET VARIABLES
grav = 0.8;
jump = 5;
smulti = 5;
resistance = 0.8;

//ARRAYS OF INFO
collidable = [oCollide];
walk_frames = ["0","1","2","3","2","1","0","4","5","6","5","4"];

//Costuming functions
function set_frame(){
	if xspeed == 0 and yspeed == 0
	{
		frame = 0;
	}
}
