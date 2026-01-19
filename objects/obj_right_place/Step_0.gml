var t = instance_place(x, y, obj_photo_Nr1); // ищем конкретный объект
if (t != noone)
{
    right_place = true;
	first_clue = true;
	//show_debug_message("first clue = " + string(first_clue));
}
else
{
    right_place = false;
	first_clue = false;
}
