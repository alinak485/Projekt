
moveDirection = 1;

xspeed = moveDirection * Running * 0.5; 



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



Running = clamp(Running,0,102)
if (Running >= 100)
Running = 101

if (keyboard_check_pressed(vk_space))
{
Running+=11;
}
else
{
Running-=1;
}

if (Running <= 0)
Running = 0;



