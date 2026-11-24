var cam = view_camera[0];

var current_x = camera_get_view_x(cam);
var current_y = camera_get_view_y(cam);

if (larping) {
    var smooth_y = lerp(current_y, target_y, 0.05);
    
    camera_set_view_pos(cam, current_x, smooth_y);
    
    if (abs(smooth_y - target_y) < 0.5) {
        camera_set_view_pos(cam, current_x, target_y);
        larping = false; // Turn off the lerp loop
    }
} else {
    // If not locked into the custom event, your camera can run its normal X/Y following logic here
}
