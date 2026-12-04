if (fading_out) {
    fade = min(1, fade + fade_speed);

    if (fade >= 1) {
        room_goto(target_room);
        fading_out = false;
    }
} else {
    fade = max(0, fade - fade_speed);

    if (fade <= 0) {
        instance_destroy();
    }
}