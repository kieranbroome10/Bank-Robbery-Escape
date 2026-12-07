// rotate sprite to match direction
image_angle = direction;
// checks if its out of the level or hit and solid object 
if x<0 || x>room_width || y<0 || y>room_height || place_meeting(x,y,obj_solid)
{
	instance_destroy();
}
