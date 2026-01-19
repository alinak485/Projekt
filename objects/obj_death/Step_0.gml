// Step Event
// Начальная скорость
speed += 0.1; // Ускорение
x += speed;   // Движение вправо

// Если объект ушел за правый край экрана - вернуть в начало
if (x > room_width + sprite_width) {
    x = -sprite_width;
    speed = 0; // Сброс скорости при повторении
}



//move_towards_point(obj_player2.x, obj_player.y, spd);