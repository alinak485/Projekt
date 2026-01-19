draw_self();

draw_set_font(fnt_dialogue); 
draw_set_color(c_white);

if (what_to_display != " ") {
    draw_text(x, y, what_to_display);
}