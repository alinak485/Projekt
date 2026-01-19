

if (hovered)
{
    draw_set_color(c_white);
    draw_set_alpha(1);

    var margin = 3;

    draw_rectangle(
        bbox_left   - margin,
        bbox_top    - margin,
        bbox_right  + margin,
        bbox_bottom + margin,
        false
    );
}

draw_self();
