//This is a very basic store test; some of the inner-workings may not be final

NPC/shopkeeper/fishmonger/Kevin_Pajorna
	name="Kevin Pajorna"
	desc="humble purveyor of fish.  I'm looking to buy fresh fish, if you're interested in selling"
	gender="male"
	hairstyle="messy2" //hairstyle number from hair.dmi
	ter_clr="brown" //colors
	sec_clr="brown"
	building="Pajorna's Fish" // This isn't really a building; see below
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Orecrestian"
	equipment=list("priwhite"=/E/clothes/apron,\
	"pribrown"=/E/clothes/pants,\
	"prilightgray"=/E/clothes/shirt,\
	"2pribrown"=/E/footwear/boots/Leath)


map/generator/Pajornas_Fish
	name="Pajorna's Fish"
	floors=1 //this building is on a map that already has a generator (Orecrest Exterior) so floors=1 and
	mainmap=0 //mainmap=0; this is so the engine will not generate excessive objects
	interior=1 // I'm leaving this at 1 even though it's outside just because it doesn't make a difference
	value=list(/obj/G/raw/fish)
	wealth=100 //this tells the game how much money the building has for trade
