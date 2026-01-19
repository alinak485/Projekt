// следующий вопрос
if (current_question < 3) {
    current_question += 1;
} else {
    //current_question = 0;
	room_goto(rm_sahas_home_bedroom);
}


if (current_answer_index < 3) {
    current_answer_index += 1;
} else {
    current_answer_index = 0;
}

// обновляем текст вопроса
message = questions[current_question];

// очистка ввода
keyboard_string = "";

// запускаем появление
state = "fade_in";
