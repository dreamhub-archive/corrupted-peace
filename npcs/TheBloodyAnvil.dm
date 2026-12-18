NPC/innkeeper/Roger_Gilick
	name="Roger Gullick"
	desc="brother of Jack Gullick and owner of the Bloody Anvil" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="messy1" //hairstyle number from hair.dmi
	ter_clr="brown" //colors
	sec_clr="brown"
	subrace="Orecrestian"
	building="The Bloody Anvil" //tag for the building this NPC works for
	trader=2 //2 means he trades goods for the business (not personal items)
NPC/servant/wench/The_Bloody_Anvil
	building="The Bloody Anvil"
map/generator/The_Bloody_Anvil
	floors=1 //this building is on a map that already has a generator so floors=1 and
	mainmap=0 //mainmap=0; this is so the engine will not generate excessive objects
	interior=1
	wealth=500 //this tells the game how much money the building has for trade
	business="tavern"
	rep=list(\
	"_beverages"=list("ale"=0,"rum"=0,"water"=0,\
		"wine"=5,"beer"=0,"whiskey"=0,"brandy"=2,"Pontran rum"=5,"Orecrestian stout"=-2,\
		"milk"=0),\
	"_foods"=list("turkey dinner"=5,"fowl"=1,"mutton"=2,"cheese"=2,"grapes"=2,"apple"=1)\
	)
map/room/The_Bloody_Anvil //place these on the map to show the game how many rooms are available
	building="The Bloody Anvil"
