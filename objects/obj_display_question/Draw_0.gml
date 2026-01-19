draw_self();
//draw_set_alpha(alpha);
//draw_set_colour(color);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_font(fnt_dialogue); 
draw_set_color(c_white);


var realquestion = questions[current_question];
draw_text_ext(x,y,realquestion,-1, room_width/2);

//draw_set_color(fade_color);
draw_set_alpha(current_alpha);
//draw_set_alpha(1);

