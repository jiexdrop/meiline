/// DRAW EVENT
draw_self();

if (laser_active) {
    var beam_length = 500;
    draw_set_color(c_red);
    draw_line_width(x, y, 
                   x + lengthdir_x(beam_length, laser_angle), 
                   y + lengthdir_y(beam_length, laser_angle), 
                   2);
    draw_set_color(c_white);
}