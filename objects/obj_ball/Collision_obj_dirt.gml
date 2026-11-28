if (other.trash_hp > 0) {
    // First hit cleans the patch.
    other.trash_hp = 0;
    other.state = 1;
    other.image_blend = c_lime;
    obj_cannon.cleared += 1;
} else if (other.state == 1) {
    // A later shot plants it.
    other.state = 2;
    other.image_blend = c_green;
    obj_cannon.ammo += 1;
}

instance_destroy();