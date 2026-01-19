// Create Event
move_speed = 0;    // Начальная скорость
acceleration = 0.2; // Ускорение
max_speed = 10;    // Максимальная скорость

// Step Event
// Увеличиваем скорость с ограничением
if (move_speed < max_speed) {
    move_speed += acceleration;
}

// Двигаем объект
x += move_speed;

// Если ушел за экран - вернуть в начало
if (x > room_width + sprite_width) {
    x = -sprite_width;
    move_speed = 0; // Сброс скорости
}