function teleport_to_room(_room) {
  if (room_exists(_room)) {
        room_goto(_room);
        return true;
    }
	 return false;
}