if (fading_out) {
    fade = min(1, fade + fade_out_speed);

    if (fade >= 1) {
        fading_out = false;
        room_goto(target_room);
    }
} else {
    fade = max(0, fade - fade_in_speed);

    if (fade <= 0) {
        instance_destroy();
    }
}