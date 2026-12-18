//This is a very basic store test; some of the inner-workings may not be final

NPC/shopkeeper/Shevik_Cresora
	name="Shevik Cresora"
	desc="professional clothier and self-proclaimed fashion icon" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="messy2" //hairstyle number from hair.dmi
	ter_clr="black" //colors
	sec_clr="blue"
	building="Shevik's Thread of Gold" //tag for the building this character works at
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Relforsian"
	equipment=list("priwhitesecgoldtrisilver"=/E/clothes/shirt/OreShirt,\
	"priblack"=/E/clothes/pants,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Sheviks_Thread_of_Gold
	name="Shevik's Thread of Gold"
	floors=2
	interior=1
	value=list(/E/clothes,/E/handwear,/obj/G/dye) //Shevik's pays full price for clothes
	//(at this point, it means you can really just trade-in clothes)
	wealth=1000 //this tells the game how much money the building has for trade
	//Shevik is fairly wealthy

obj/furniture/container/shelf/clothes_shelf/Sheviks
	owner="Shevik's Thread of Gold" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	// clothes_shelf automatically spawns clothes and restocks, so we no longer need the item stocking code here.
	stocktypes=list(/E/clothes/shirt,/E/clothes/pants,/E/clothes/skirt/OreSkirt,\
		/E/clothes/cloak,/E/clothes/vest,/E/clothes/hrobe,\
		/E/clothes/cape,/E/clothes/coat/LohrJacket,/E/clothes/coat/OreJacket,/E/clothes/coat/RelJacket,\
		/E/clothes/cowl,/E/clothes/dress/OreDress,\
		/E/clothes/apron,/E/clothes/facial/eyepatch,/E/clothes/facial/headband,/E/clothes/facial/masque,\
		/E/clothes/hat/pointy,/E/clothes/facial/monocle,/E/clothes/underwear/bra,/E/clothes/underwear/briefs,\
		/E/clothes/underwear/panties,/E/clothes/underwear/corset,/E/clothes/hat/Lohr,/E/clothes/hat/RelTricorne,\
		/E/handwear/gloves,/E/clothes/facial/bandana,/E/clothes/coat/PonCoat)

obj/furniture/container/shelf/Sheviks_dye
	owner="Shevik's Thread of Gold" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	stocktypes=list(/obj/G/dye)
	autostock=1


