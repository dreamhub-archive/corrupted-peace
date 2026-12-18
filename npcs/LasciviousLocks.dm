//This is an example barber

NPC/barber/Lascivious_Locke
	name="Lasivian Locke"
	desc="but most call me \'Lascivious Locke\', I own and operate this barber shop"
	gender="female"
	hairstyle="lbang3" //hairstyle number from hair.dmi
	ter_clr="black" //colors
	sec_clr="green"
	building="Lascivious Locke\'s" //tag for the building this character works at
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Lohrian"
	equipment=list("priredsecgold"=/E/clothes/underwear/corset,\
	"priblack"=/E/clothes/skirt/OreSkirt,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Lascivious_Lockes
	name="Lascivious Locke\'s"
	floors=1
	interior=1
	wealth=1000 //this tells the game how much money the building has for trade--Barbers don't really need this, but whatever

