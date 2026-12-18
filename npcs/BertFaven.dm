NPC/shopkeeper/Bert_Faven
	name="Bert Faven"
	desc="I run Alchemical Supply" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="tradesman1" //hairstyle number from hair.dmi
	ter_clr="light khaki" //colors
	sec_clr="brown"
	building="Bert's Alchemical Supply" //tag for the building this character works at
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Orecrestian"
	equipment=list("priwhite"=/E/clothes/apron,\
	"priblack"=/E/clothes/pants,\
	"pribrown"=/E/clothes/shirt,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Alchemical_Supply
	name="Bert's Alchemical Supply"
	floors=2
	mainmap=1
	interior=1
	value=list(/obj,/obj/G/raw/ingredient) // Buys anything.
	wealth=1000

obj/furniture/container/shelf/general_shelf/Bert
	owner="Bert's Alchemical Supply" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	// Here is an explicitly defined stocktypes list that you can use as an example
	autostock=1

	stocktypes=list(/obj/G/raw/ingredient/plant/crimson_down_petals,\
		/obj/G/raw/ingredient/plant/messicar_leaves,/obj/G/raw/ingredient/plant/palimone_leaves,\
		/obj/G/raw/ingredient/plant/rosewood_leaves,/obj/G/raw/ingredient/plant/rosewood_petals,\
		/obj/G/raw/ingredient/plant/shinder_leaves,/obj/G/raw/ingredient/plant/waterlace_petals)
	// Example of a custom stock function
	Stock()
		while(contents.len<stocknum)
			var/list/weightedstock=stocktypes
			for(var/atom/AA in src)
				if("[AA.type]" in weightedstock)
					weightedstock["[AA.type]"]=max(weightedstock["[AA.type]"]-15,1)
			var/picked=text2path(pickweight(weightedstock))
			weightedstock["[picked]"]=max(weightedstock["[picked]"]-15,1)
			var/obj/G/raw/ingredient/newItem = new picked(src)
			newItem.amount = 20
			newItem.Update_Suffix()

		UpdateAppearance()