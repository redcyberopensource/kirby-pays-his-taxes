function make_circle(x,y,angle,numprojectiles,spd,obj){
	var a;

	for (var i = 0; i < numprojectiles; i += 1)
	{
	    a = instance_create_depth(x,y,0,obj);
	    a.speed = spd;
	    a.direction = angle + i * (360 / numprojectiles);
	}
}