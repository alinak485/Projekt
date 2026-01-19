


// Фон
draw_set_color(fill_color);
draw_rectangle(x, y, x + box_width, y + box_height, false);

// Обводка имитацией толщины
draw_set_color(border_color);
for (var i = 0; i < 2; i++)  // толщина = 2 пикселя
{
    draw_rectangle(x - i, y - i, x + box_width + i, y + box_height + i, false);
}

// Текст
draw_set_color(text_color);
for (var i = 0; i < array_length(text_lines); i++)
{
    var tx = x + padding_x;
    var ty = y + padding_y + i * string_height("A");
    draw_text(tx, ty, text_lines[i]);
}
