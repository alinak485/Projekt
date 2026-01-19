draw_self();

if (correct_answer == true){
	show_debug_message("correct answer is "+ string(correct_answer));
draw_text(room_width/2,room_height/2,"You solved it");
}

else {
	draw_text(room_width/2,room_height/2," ");
}