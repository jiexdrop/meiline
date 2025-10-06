var xx = irandom_range(0, room_width* 0.25);
var yy = irandom_range(0, room_height* 0.25);
// Create an enemy at position (x, y) on a specific layer
var enemy = instance_create_layer(xx, yy, "Instances", obj_enemy);

// Optional: modify variables after spawning
enemy.hp = 10;
enemy.speed = 0;
enemy.image_index = 1
alarm[0] = 60
