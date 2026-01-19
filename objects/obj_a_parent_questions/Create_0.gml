
message = "";

cursor = "|";
delay = 40;
question_appearance = 60;
alarm[0]= delay;
alarm[1] = question_appearance;
alarm[2] = 120;


player_answers = array_create(4, ""); //а хули тут 4 это 4 а не 3 это как понимать
current_answer_index = 0;

questions = [
  "question nr 0",
    "What is your name?",
    "Do you know who am I?",
	"Is there anyone behind you? (q nr 4)"
];

current_question = 0;


fade_duration = 60;


current_alpha = 0;
fade_duration = 30; 
fade_speed = 1 / fade_duration;

state = "idle";   //"idle", "fade_out", "fade_in"



what_to_display = " ";





