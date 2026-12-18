NPC/innkeeper/Billy
	name="Garis Kale"
	desc="retired adventurer and proprieter of the Glory Vein" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="1" //hairstyle number from hair.dmi
	ter_clr="dark gray" //colors
	sec_clr="brown"
	building="The Parkview Glade" //tag for the building that Garis works at
	trader=2 //2 means he trades goods for the business (not personal items)
NPC/servant/wench/The_Parkview_Glade
	building="The Parkview Glade"
map/generator/The_Parkview_Glade
	floors=6
	interior=1
	wealth=2000 //this tells the game how much money the building has for trade
	rep=list(\
	"_beverages"=list("ale"=3,"rum"=3,"water"=1,\
		"wine"=5,"beer"=3,"whiskey"=3,"brandy"=3),\
	"_foods"=list("turkey dinner"=5,"fowl"=1,"mutton"=2,"cheese"=2,"grapes"=2,"apple"=1)\
	)
map/room/The_Parkview_Glade //place these on the map to show the game how many rooms are available
	building="The Glory Vein"
