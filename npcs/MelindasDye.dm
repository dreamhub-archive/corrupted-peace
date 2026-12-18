//This is a very basic store test; some of the inner-workings may not be final

NPC/shopkeeper/Melinda_Gerst
	name="Melinda Gerst"
	desc="professional dye collector" //NPC's description (when asked "who are you")
	gender="female"
	hairstyle="lbang2"
	ter_clr="gold" //colors
	sec_clr="blue"
	building="Melinda's Dye Emporium" //tag for the building this character works at
	trader=2 //2 means she trades goods for the business (not personal items)
	subrace="Relforsian"
	equipment=list("priwhitesecgoldtrisilver"=/E/clothes/shirt/OreBlouse,\
	"priblack"=/E/clothes/pants,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Melindas_Dye_Emporium
	name="Melinda's Dye Emporium"
	floors=1
	interior=1
	value=list(/obj/G/dye)
	wealth=500 //this tells the game how much money the building has for trade

obj/furniture/container/shelf/Melindas_dye
	owner="Melinda's Dye Emporium" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	stocktypes=list(/obj/G/dye)
	autostock=1


