NPC/librarian/Fessa_Torili
	name="Fessa Torili"
	desc="I maintain the Library of Orecrest" //NPC's description (when asked "who are you")
	gender="female"
	hairstyle="lbang1" //hairstyle from fhair.dmi
	ter_clr="dark brown" //colors
	sec_clr="dark brown"
	building="Library of Orecrest" //tag for the building this character works at
	subrace="Ajyendari"
	equipment=list("prigray"=/E/clothes/apron,\
	"pridark red"=/E/clothes/pants,\
	"prilight red"=/E/clothes/shirt/OreBlouse,\
	"priblack"=/E/footwear/boots/Leath)

map/generator/Library_of_Orecrest
	floors=4
	mainmap=1
	interior=1
	treasure=list(/obj/G/readable/book) // Buys anything.
	wealth=1000

