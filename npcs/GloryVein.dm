NPC/innkeeper/Garis_Kale
	name="Garis Kale"
	desc="retired adventurer and proprietor of the Glory Vein" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="tradesman1" //hairstyle number from hair.dmi
	ter_clr="dark gray" //colors
	sec_clr="brown"
	building="The Glory Vein" //tag for the building that Garis works at
	subrace="Orecrestian"
	trader=2 //2 means he trades goods for the business (not personal items)

NPC/servant/wench/Glory_Vein
	building="The Glory Vein"
map/generator/The_Glory_Vein
	mainmap = 0
	interior = 1
	wealth=1000 //this tells the game how much money the building has for trade
	business="inn/tavern"
	rep=list(\
	"_beverages"=list("ale"=0,"rum"=0,"water"=0,\
		"wine"=0,"beer"=0,"whiskey"=0,"brandy"=0,"Maskeian vodka"=5,"Sharnean wine"=5,\
		"Orecrestian stout"=-2,"Darodinese mead"=3,"milk"=0),\
	"_foods"=list("turkey dinner"=5,"fowl"=1,"mutton"=2,"cheese"=2,"grapes"=2,"apple"=1)\
	)
map/room/The_Glory_Vein //place these on the map to show the game how many rooms are available
	building="The Glory Vein"

