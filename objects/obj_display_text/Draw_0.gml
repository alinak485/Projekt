draw_self();
draw_set_valign(fa_left); //это чтоб текст не прыгал при абзаце!!

draw_set_font(fnt_dialogue); 
draw_set_color(c_white);

draw_text(x,y, message + cursor);


