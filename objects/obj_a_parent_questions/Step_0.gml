if (string_width(keyboard_string)< 500) //spritewidth was here
message = keyboard_string;

if (current_answer_index <= 3) {
        player_answers[current_answer_index] = keyboard_string;	
    }
	

if (keyboard_check_pressed(vk_enter)&& state == "idle") {
    state = "fade_out";
}




if (state == "fade_out") {
    current_alpha -= fade_speed;
    
    if (current_alpha <= 0) {
        current_alpha = 0;
        alarm[1] = 1; // ждём 1 кадр и запускаем fade in
        state = "wait";
    }
}

if (state == "fade_in") {
    current_alpha += fade_speed;
    
    if (current_alpha >= 1) {
        current_alpha = 1;
        state = "idle";
    }
}



