reset_dialogue_defaults();

switch(choice_variable){

// =======================================================
// FIRST DIALOGUE — выбор комнаты или продолжение
// =======================================================
case -1:
{
    var i = 0;

    // Line 0
    myText[i]    = "Hello.";
    mySpeaker[i] = id;

    // Line 1
    i++;
    myText[i]    = "Where do you want to go?";
    mySpeaker[i] = id;

    //// Line 2 — выбор комнаты или продолжение
    //i++;
    //myText[i]    = ["The desk", "Continue dialogue", "Running"];
    //myTypes[i]   = 1;
    //mySpeaker[i] = obj_player1;
    //myScripts[i] = [
    //    [teleport_to_room, _room2],
    //    [change_variable, id, "choice_variable", "continue_dialogue"],
    //    [teleport_to_room, _room3]
    //];
	
	  // Line 2 — выбор комнаты или продолжение
    i++;
    myText[i]    = ["The desk", "Continue dialogue", "Running","Questions"];
    myTypes[i]   = 1;
    mySpeaker[i] = obj_player1;
    myScripts[i] = [
        [teleport_to_room, rm_table_with_information],
        [change_variable, id, "choice_variable", "continue_dialogue"],
        [teleport_to_room, rm_running],
		[teleport_to_room, rm_questions_to_player]
    ];
	
	
	
	
    myNextLine[i] = [-1, 3, -1,-1]; // для continue_dialogue идём к Line 3

    // Line 3 — выбор информации
    i++;
    myText[i]    = "What information do you want?";
    mySpeaker[i] = id;

    // Line 4 — выбор информации
    i++;
    myText[i]    = ["Information about the dark-haired girl", "Information about the light-haired girl"];
    myTypes[i]   = 1;
    mySpeaker[i] = obj_player1;
	myNextLine[i]	= [5,6];
    myScripts[i] = [
        [change_variable, id, "choice_variable", "girl"],
        [change_variable, id, "choice_variable", "man"]
    ];
   

    // Line 5 
    i++;
    myText[i]    = "She is supposed to be at the top part of the board.";
    mySpeaker[i] = id;
    myNextLine[i] = -1;
	
	//Line 6 
	  i++;
    myText[i]    = "She is supposed to be on the right bottom side of the board.";
    mySpeaker[i] = id;
    myNextLine[i] = -1;
	#endregion
break;
}

// =======================================================
// CASE — информация о девушке
// =======================================================
case "girl":
#region
    var i = 0;

    // Line 0
    myText[i]    = "As i said, she is supposed to be at the top part of the board.";
    mySpeaker[i] = id;
    myNextLine[i] = 0; // идём к следующей строке
choice_variable	= -1;

#endregion

break;

// =======================================================
// CASE — информация о мужчине
// =======================================================
case "man":
#region
    var i = 0;

    // Line 0
    myText[i]    = "As i said,she is supposed to be on the right bottom side of the board.";
    mySpeaker[i] = id;
    myNextLine[i] = 1; // идём к следующей строке
	
	myText[i]    = "Do you want to go somewhere else?";
    mySpeaker[i] = id;
    myNextLine[i] = 1; // идём к следующей строке
choice_variable	= -1;
#endregion

break;

// =======================================================
// CASE — продолжение диалога после выбора комнаты
// =======================================================
case "continue_dialogue":
{
    var i = 0;

    // Line 0
    myText[i]    = "Let's continue our conversation here.";
    mySpeaker[i] = id;

    // Line 1 — выбор информации
    i++;
    myText[i]    = ["Information about the girl", "Information about the man"];
    myTypes[i]   = 1;
    mySpeaker[i] = obj_player1;

    myNextLine[i] = [-1, -1]; // переход на отдельные case
}
break;

}
