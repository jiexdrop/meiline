// Create event
base_width  = 1280 * 0.25;
base_height = 720 * 0.25;

// Target window size (what the player sees)
win_width  = 1280;
win_height = 720;

// Set window size
window_set_size(win_width, win_height);

// Figure out the scale that fits while keeping aspect ratio
scale_x = win_width / base_width;
scale_y = win_height / base_height;
scale   = min(scale_x, scale_y);

// Final viewport size (integer scaling optional)
vp_width  = base_width * scale;
vp_height = base_height * scale;

// Center the viewport inside the window
vp_x = (win_width  - vp_width)  * 0.5;
vp_y = (win_height - vp_height) * 0.5;

// Create camera
cam = camera_create();
camera_set_view_size(cam, base_width, base_height);
camera_set_view_pos(cam, 0, 0);

// Enable view and assign camera
view_enabled = true;
view_set_visible(0, true);
view_set_camera(0, cam);

// Apply viewport
view_set_wport(0, vp_width);
view_set_hport(0, vp_height);
view_set_xport(0, vp_x);
view_set_yport(0, vp_y);

// GUI matches base resolution (so UI elements don’t stretch)
display_set_gui_size(base_width, base_height);