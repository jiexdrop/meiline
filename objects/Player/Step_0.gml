// Step Event

var _right = InputValue(INPUT_VERB.RIGHT);
var _left = InputValue(INPUT_VERB.LEFT);
var _down = InputValue(INPUT_VERB.DOWN);
var _up = InputValue(INPUT_VERB.UP);

var _h_input = _right - _left;
var _v_input = _down - _up;

var _move_speed = 1;

// Normalize diagonal movement
if (_h_input != 0 || _v_input != 0) {
    var _dir = point_direction(0, 0, _h_input, _v_input);
    x += lengthdir_x(_move_speed, _dir);
    y += lengthdir_y(_move_speed, _dir);
}


if (InputCheck(INPUT_VERB.SHOOT)) {  // Held down
    laser_active = true;
    laser_angle = point_direction(x, y, mouse_x, mouse_y);
    
    // Raycast for continuous damage
    var hit = collision_line(x, y, 
                            x + lengthdir_x(500, laser_angle), 
                            y + lengthdir_y(500, laser_angle), 
                            obj_enemy, false, true);
    if (hit != noone) {
        hit.hp -= 0.5;  // Damage per frame
    }
} else {
    laser_active = false;
}

