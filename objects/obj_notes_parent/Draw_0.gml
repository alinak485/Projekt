//if (hovered)
//{
//    draw_set_color(c_white);
//    draw_set_alpha(1);

//    var offs = 5;

//    for (var dx = -offs; dx <= offs; dx++)
//    {
//        for (var dy = -offs; dy <= offs; dy++)
//        {
//            if (dx != 0 || dy != 0)
//            {
//                draw_sprite_ext(
//                    sprite_index,
//                    image_index,
//                    x + dx,
//                    y + dy,
//                    image_xscale,
//                    image_yscale,
//                    image_angle,
//                    c_white,
//                    1
//                );
//            }
//        }
//    }
//}

if (hovered && outline_sprite != noone)
{
    draw_sprite(outline_sprite, 0, id.x, id.y);
}


draw_self();
