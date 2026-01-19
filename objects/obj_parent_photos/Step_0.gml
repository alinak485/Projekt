

if (mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id))
{
 following = true;
    drag_offset_x = x - mouse_x;
    drag_offset_y = y - mouse_y;
}

// движение
if (following)
{
    x = mouse_x + drag_offset_x;
    y = mouse_y + drag_offset_y;
}


if (mouse_check_button_released(mb_left))
{
    following = false;
}









