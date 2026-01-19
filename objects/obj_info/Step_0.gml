x = obj_photo_Nr2.x - 30;
y = obj_photo_Nr2.y + 150;


// Разбиваем текст на строки под max_width
text_lines = [];
var words = string_split(text_to_draw, " ");
var line = "";
var line_width = 0;

for (var i = 0; i < array_length(words); i++)
{
    var test_line = (line == "") ? words[i] : line + " " + words[i];
    var w = string_width(test_line);

    if (w + 2*padding_x <= max_width)
    {
        line = test_line;  // добавляем слово в строку
    }
    else
    {
        array_push(text_lines, line);
        line = words[i]; // новое слово на следующую строку
    }
}

// Добавляем последнюю строку
array_push(text_lines, line);

// Вычисляем ширину и высоту прямоугольника
box_width = 0;
for (var i = 0; i < array_length(text_lines); i++)
{
    box_width = max(box_width, string_width(text_lines[i]) + 2*padding_x);
}
box_width = min(box_width, max_width);

box_height = array_length(text_lines) * string_height("A") + 2*padding_y;

