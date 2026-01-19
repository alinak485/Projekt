
var t = instance_place(x, y, obj_photo_Nr2); // ищем конкретный объект
if (t != noone)
{
    right_place = true;
	second_clue = true;
	//show_debug_message("second clue = " + string(second_clue));
}
else
{
    right_place = false;
	second_clue = false;
}
