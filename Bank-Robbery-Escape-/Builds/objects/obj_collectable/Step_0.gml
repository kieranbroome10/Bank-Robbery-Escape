// checks for player collision
if place_meeting(x,y,obj_player) && !collected
{
	// this means access the player manager 
	with (obj_player_manager)
	{
		collectable ++;
	}
	collected = true;
}
if collected 
{
	y -=2; // move upwards
	image_alpha -= 0.05; //start fading
	if image_alpha <=0 // once invisible
	{
		instance_destroy();
	}
}
