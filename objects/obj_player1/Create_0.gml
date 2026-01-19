//
//depth = 2;
spd = 2;

//--------Dialogue Stuff
reset_dialogue_defaults();
myPortrait			= spr_portrait_player;
myVoice				= snd_voice2;
myFont				= fnt_dialogue;
myName				= "Sasha";

myPortraitTalk		= spr_portrait_examplechar_mouth;
myPortraitTalk_x	= 26;
myPortraitTalk_y	= 44;
myPortraitIdle		= spr_portrait_examplechar_idle;



//ьving 
moveDirection = 0;
faceX =1;


OnGround = true;

moveSpeed = 5.5;
xspeed = 0;
yspeed = 0;

//jumping (залезать может на предметы? )
grav = .1;
termVel = 4;
jumpSpeed = -3.15;

idleSpr = spr_player_walk_down;
walkSpr = spr_player_walk_right;

