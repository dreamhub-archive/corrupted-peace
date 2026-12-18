//This is a very basic store test; some of the inner-workings may not be final

NPC/shopkeeper/Horvac_Bilman
	name="Horvac Bilman"
	desc="I am uninteresting right now" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="tradesman2" //hairstyle number from hair.dmi
	ter_clr="light brown" //colors
	sec_clr="brown"
	building="Horvac's General Supplies" //tag for the building this character works at
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Orecrestian"
	equipment=list("priwhite"=/E/clothes/apron,\
	"priblack"=/E/clothes/pants,\
	"pribrown"=/E/clothes/shirt,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Horvacs_Supplies
	name="Horvac's General Supplies"
	floors=1
	mainmap=1
	interior=1
	value=list(/obj,/E) // Buys anything.
	wealth=1000

obj/furniture/container/shelf/general_shelf/Hervac
	owner="Horvac's General Supplies" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	// Here is an explicitly defined stocktypes list that you can use as an example
	autostock=1
	stocktypes=list(/obj/G/dye,/obj/G/dye,/obj/G/dye,/E/light/lantern,/E/light/torch,/obj/G/container/backpack,/E/fishing_rod)
