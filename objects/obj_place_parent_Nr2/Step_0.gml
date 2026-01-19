var first_c = false;
var second_c = false;
//yме нужно научиться запихивать много объекстов в один класс, чтобы от туда ими управлять 
// проверяем всех детей родителя
with (obj_place_parent_Nr2)
{
    if (first_clue) first_c = true;
    if (second_clue) second_c = true;
}

if (first_c && second_c)
{
    correct_answer = true;
    show_debug_message("correct answer " + string(correct_answer));
	room_goto(rm_sahas_home_bedroom);
}
else {
	correct_answer = false;
}
