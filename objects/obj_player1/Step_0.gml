rightkey = keyboard_check(ord("D")) + keyboard_check (vk_right);
leftkey = keyboard_check(ord("A")) + keyboard_check (vk_left);
jumpkeyPressed = keyboard_check(ord("W"));
//jumpkeyPressed = keyboard_check(ord("W")) + keyboard_check(vk_up);
downkey = keyboard_check(ord("S")) + keyboard_check(vk_down);

moveDirection = rightkey - leftkey; //все как в туториале 1 

if moveDirection !=0 { faceX = moveDirection; }; //новое из туториала 2

faceY = 0; //не менять место иначе все взорвется

if (downkey) { faceY = 1; }

else if (jumpkeyPressed) {faceY = -1;}


xspeed = moveDirection * moveSpeed; 


var _ver = keyboard_check(ord("S")) - jumpkeyPressed;


var _subPixel = .5;
if place_meeting(x + xspeed, y,obj_wall )
{
 var _pixelCheck = _subPixel * sign(xspeed);
 
 while !place_meeting(x+_pixelCheck, y, obj_wall)
 {
	 x+=_pixelCheck;
 }
 
 xspeed=0;
 
}

x+= xspeed;


// jumping and gravity 
yspeed += grav;
 if jumpkeyPressed && place_meeting (x, y +1, obj_wall)
 {
	 yspeed = jumpSpeed;
 }
 
  var _subPixel = .5;
 if place_meeting (x,y+ yspeed, obj_wall)
 {
	 var _pixelCheck = _subPixel * sign(yspeed);
	 while !place_meeting (x, y + _pixelCheck, obj_wall)
	 {
		 y+= _pixelCheck;
	 }
	 yspeed =0;
	
 }
 
 	if yspeed >=0 && place_meeting(x,y+1,obj_wall)
	{
		OnGround= true;
	} else{
		OnGround= false;
	}
 
 y += yspeed; 
 

if (!OnGround)
{
    sprite_index = spr_player_walk_up;
}



else if (faceY != 0)
{
	if (faceY == 1)
	  sprite_index = spr_player_walk_down;
	else 
	  sprite_index = spr_player_walk_up;
}


 else if (abs(xspeed) > 0) //мессто для анимации ходьбы 
{
    if (faceX == 1)
        sprite_index = spr_player_walk_left;
    else
        sprite_index = spr_player_walk_right;
}




