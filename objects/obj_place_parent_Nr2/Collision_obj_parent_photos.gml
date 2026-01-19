

if (mouse_check_button_released(mb_left))
{
    // ищем фотку под мышью
    var dragged = instance_position(mouse_x, mouse_y, obj_parent_photos);

    if (dragged != noone)
    {
        // проверяем, соприкоснулась ли фотка с этим местом
        if (position_meeting(dragged.x, dragged.y, id))
        {
            // магнитим к этому месту
            dragged.x = x;
            dragged.y = y;
        }
    }
}
