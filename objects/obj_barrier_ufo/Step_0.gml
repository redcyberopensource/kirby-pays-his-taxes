// Step Event
if (global.powerup == 9 && !has_triggered_movement) 
{
    target_y = y - 120;
    has_triggered_movement = true;
}

y = lerp(y, target_y, 0.1); 