//The idea is (not) simple
//We call a proc on a 'seed' node and define width + height + offset of the spawn room to decide the area we fill
//Whenever we create a room, we add any untouched helpers (see: hasn't had a room generated yet) to a list
//To add on to this, we pick a room datum at random, and check if it fits by checking each rectangle against the map
//both seeing if it fits in the bounds and if it touches anything already generated
//If it doesn't fit, delete the helper (unless it's marked for an existing PoI)
//If helpers are all gone, job done :D

//Every time a room is spawned, we look for its helpers and add them to the list in the proc

//Then, to redo it
//Trigger a teleporting/falling/something sequence for every player mob on the level
//Then qdel everything in the z-level in those areas marked unsafe
//Then we respawn a "starter" room with helpers at the seed and do it all again, baby!

//To add PoIs, we have a list of existing PoIs filled and entrances to them
//If a helper is close to a PoI, we don't generate a room and instead mark both that helper (which we remove from the global list) and the PoI helper
//then after generation we draw a line and create a line of lattices between them


/obj/effect/dungeon_helper
	icon = 'icons/misc/map_helpers.dmi'
	icon_state = ""
	anchored = TRUE
	// Unless otherwise specified, layer above everything
	layer = ABOVE_MOB_LAYER

/obj/effect/dungeon_helper/seed //This is the place we start all generation at. It's persistent so we can re-use it.
	name = "dungeon generator seed"
	icon_state = "seed"
	var/width = 1 //mapper needs to define these in mapping, it's the area we wanna fill with rooms;
	var/height = 1
	var/offset_x = 0 //how much to offset the bounds by
	var/offset_y = 0
	var/datum/map_template/dungeon_room/starting_room/starter_room

/obj/effect/dungeon_helper/seed/proc/generate_dungeon() //god help me
	if(width = 1 || height = 1) //checking if a mapper defined these
		message_admins("A MAPPER SERIOUSLY FUCKED UP AND [src] DOES NOT HAVE A WIDTH OR HEIGHT SET! KILL THEM WITH A HATCHET!")
		return FALSE
	var/list/entrance_locations
	starter_room.load(get_turf(src), TRUE)
