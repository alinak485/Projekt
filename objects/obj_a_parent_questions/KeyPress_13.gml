

if (object_index == obj_show_message) {

    if (current_question == 3) {

        if (string_lower(message) == "yes") {
            what_to_display = string("you are right, you just can't see it");
			
        } else {
            what_to_display = string("wrong answer");
        }

    } else {
        what_to_display = string(" ");
    }
}
