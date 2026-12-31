//we put our maps here :D

/datum/map_template/dungeon_room
	name = "someone fucked up"
	var/list/floorplan //tracks the width and height of the 'boxes' we use in generate_dungeon
	var/list/entrances //tracks the location of the entrances and their entry direction
	var/roomid = null //just make this any unique number
	//todo: add var with the actual room
	var/unique_per_dungeon = FALSE //can we only have one of this room per dungeon generation
	var/room_to_load //the actual room itself
//FIGURE OUT HOW MAP_TEMPLATE WORKS!!! WE GOTTA USE IT TO ACTUALLY LOAD THE MAP!!!

//the floorplan defines the shape of the room for checking if we can place it
//create boxes using it that encompass your map and no bigger
//the first value (key) is the bottom left corner of a box (x coord, y coord)
//the second value (value) is the size of the box (width x height)
//make sure these boxes cover the room and no more

//the entrances is just a list of the location of entrances and their facing outwards

/datum/map_template/dungeon_room/starting_room
	name = "Starting Room" //todo: give this room an actual area
	floorplan = (
		"1,1" = "9x7"
	)
	entrances = (
		"5,7" = NORTH,
		"9,4" = EAST,
		"5,1" = SOUTH,
		"1,4" = WEST
	)
	width = 9
	height = 7
	roomid = 001
	mappath = "modular_aerugo/code/controllers/subsystem/dungeon_rooms/starting_room.dmm"
	annihilate = TRUE


/datum/map_template/dungeon_room/example
	name = "Example" //todo: give this room an actual area
	floorplan = (
		"1,1" = "3x3",
		"4,1" = "2x2"
	)
	entrances = (
		"2,1" = SOUTH
	)
	width = 5
	height = 3
	roomid = 69
	mappath = "modular_aerugo/code/controllers/subsystem/dungeon_rooms/example.dmm"
