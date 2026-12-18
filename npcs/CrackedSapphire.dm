NPC/innkeeper/Nameson_Monucabe
	name="Names Monucabe"
	desc="The name's Nameson Monucabe, but you can call me 'Names'." //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="ponbraids1"
	ter_clr="darkbrown"
	sec_clr="sepia"
	building="The Cracked Sapphire" //tag for the building that Garis works at
	subrace="Pontran"
	trader=2 //2 means he trades goods for the business (not personal items)
	factiontag="Indigo Brand"

NPC/servant/wench/Cracked_Sapphire
	building="The Cracked Sapphire"
map/generator/The_Cracked_Sapphire
	mainmap = 0
	interior = 1
	wealth=1000 //this tells the game how much money the building has for trade
	business="inn/tavern"
	rep=list(\
	"_beverages"=list("ale"=0,"rum"=0,"water"=0,\
		"wine"=0,"beer"=0,"whiskey"=0,"brandy"=0,"Maskeian vodka"=5,"Sharnean wine"=5,\
		"Orecrestian stout"=-2,"Darodinese mead"=3,"milk"=0,"Pontran rum"=0),\
	"_foods"=list("turkey dinner"=5,"fowl"=1,"mutton"=2,"cheese"=2,"grapes"=2,"apple"=1)\
	)
map/room/The_Cracked_Sapphire //place these on the map to show the game how many rooms are available
	building="The Cracked Sapphire"


NPC/IndigoRush/Tinemen_Debromes
	name="Tiny Debromes"
	subrace="Pontran"
	hairstyle="ponbraids2"
	ter_clr="sepia"
	sec_clr="gold"
	desc="Tinemen Debromes, please." //NPC's description (when asked "who are you")
	equipment=list("pridarkbluesecgold"=/E/clothes/vest/OreVest,\
	"priblack"=/E/clothes/pants,\
	"hatchet"=/E/weapon/PonHatchet/Steel,\
	"machete"=/E/weapon/PonMachete/Steel)
	techniquetag="Sea Devil - Ruthless;exceptional"
	factiontag="Indigo Brand"

//		equipment=list("pribluesecdarkbluetrisilver"=/E/clothes/shirt/OreShirt,\
//	"pridarkblue"=/E/clothes/pants,\
//	"priblack"=/E/footwear/boots/Leath,\
//	"sword"=/E/weapon/shortsword/Iron)

NPC/IndigoRush/Elimle_Debromes
	name="Elimle Debromes"
	subrace="Pontran"
	hairstyle="ponytail2"
	gender="female"
	ter_clr="sepia"
	sec_clr="gold"
	desc="Hey, I'm Elimle Debromes." //NPC's description (when asked "who are you")
	equipment=list("pridarkblue"=/E/clothes/underwear/bra,\
	"priblack"=/E/clothes/pants)
	techniquetag="Sea Devil - Boundless;exceptional"
	factiontag="Indigo Brand"

NPC/IndigoRush/Bacive_Abrens
	name="Bacive Abrens"
	subrace="Pontran"
	hairstyle="bald0"
	sec_clr="darkbrown"
	desc="Bacive Abrens." //NPC's description (when asked "who are you")
	equipment=list("pridarkbluesecdark orangetriwhite"=/E/clothes/coat/PonCoat,\
	"pridarkbrown"=/E/clothes/pants,\
	"priblack"=/E/footwear/boots/Leath,\
	"cuirass"=/E/cuirass/leath/RelLeath,\
	"saber"=/E/weapon/PonSaber/Steel)
	techniquetag="Sea Devil - Heartless;exceptional"
	factiontag="Indigo Brand"
// Lucy, Sam, James, Tiny, Veronica, Marcus, Mike, Gavin, Grim/Glumdock
