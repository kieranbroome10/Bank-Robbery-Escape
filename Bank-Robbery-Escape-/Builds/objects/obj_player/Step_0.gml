// Input Values 
left = keyboard_check(ord("A"));
right = keyboard_check(ord("D"));
up = keyboard_check(ord("W"));
down = keyboard_check(ord("S"));

// Direction on the X-axis
hspd = right - left;

//Direction on the Y-axis
vspd = down - up;

//Multiplier * X Direction
// update face to our moving direction
face = hspd;
hspd *= spd;

//Multiplier * Y Direction
vspd *= spd;

// X-axis
// Before the line x+= hspd
if (place_meeting(x + hspd,y,obj_solid))
{
	hspd = 0;
}
if place_meeting(x,y + vspd,obj_solid)
{
	vspd = 0;
}
x += hspd;

// Y-axis
y += vspd;
// firing button pressed 
if mouse_check_button_pressed(mb_left)
{
	// use a local variable for the bullet, so we can access it easier later 
	var bullet = 
	instance_create_layer(x,y-23,"Projectiles",obj_projectile);
	// set the direction of the bullet we have made 
	if face == 1
	{
		bullet.direction = 0;
	}
	else
	{
		bullet.direction = 180;
	}
// set the speed of the bullet we have just made 
bullet. speed = 11;}
