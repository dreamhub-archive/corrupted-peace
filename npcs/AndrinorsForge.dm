//This is a very basic store test; some of the inner-workings may not be final

NPC/shopkeeper/Davin_Bregger
	name="Davin Bregger"
	desc="owner and maintainer of the original forge of Andrinor" //NPC's description (when asked "who are you")
	gender="male"
	hairstyle="tradesman3" //hairstyle number from hair.dmi
	ter_clr="brown" //colors
	sec_clr="brown"
	building="Andrinor's Forge" //tag for the building this character works at
	trader=2 //2 means he trades goods for the business (not personal items)
	subrace="Orecrestian"
	equipment=list("priwhite"=/E/clothes/apron,\
	"priblack"=/E/clothes/pants,\
	"pribrown"=/E/clothes/shirt,\
	"2priblack"=/E/footwear/boots/Leath)

map/generator/Andrinors_Forge
	name="Andrinor's Forge"
	floors=1 //this building is on a map that already has a generator so floors=1 and
	mainmap=0 //mainmap=0; this is so the engine will not generate excessive objects
	interior=1
	value=list(/E/weapon,/E/shield,/E/footwear/boots,/E/cuirass,/E/greaves,/E/pauldrons,\
	/E/handwear/gauntlets,/E/headgear/helmet)
	wealth=3000 //this tells the game how much money the building has for trade

obj/furniture/container/rack/weapon_rack/Andrinors_Forge
	owner="Andrinor's Forge" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	// weapon_rack automatically spawns weapons and restocks, so we no longer need the item stocking code here.
	stocktypes=list(/E/weapon/bastard_sword/Iron,/E/weapon/bastard_sword/Steel,\
		/E/weapon/dagger/Iron,/E/weapon/dagger/Steel,\
		/E/weapon/fist_mace/Steel,\
		/E/weapon/halberd/Iron,/E/weapon/halberd/Steel,\
		/E/weapon/hatchet/Iron,/E/weapon/hatchet/Steel,
		/E/weapon/jyen/Steel,/E/weapon/jyen/Silver,\
		/E/weapon/longsword/Iron,/E/weapon/longsword/Steel,\
		/E/weapon/mace/Iron,/E/weapon/mace/Steel,\
		/E/weapon/morningstar/Iron,/E/weapon/morningstar/Steel,\
		/E/weapon/sarmolok/Iron,/E/weapon/sarmolok/Steel,\
		/E/weapon/scimitar/Iron,/E/weapon/scimitar/Steel,\
		/E/weapon/shortsword/Iron,/E/weapon/shortsword/Steel,\
		/E/weapon/virago/Iron,/E/weapon/virago/Steel,\
		/E/weapon/spear/Iron,/E/weapon/spear/Steel,\
		/E/weapon/waraxe/Iron,/E/weapon/waraxe/Steel,\
		/E/weapon/warcleaver/Iron,/E/weapon/warcleaver/Steel,\
		/E/weapon/darcleaver/Iron,/E/weapon/darcleaver/Steel,\
		/E/weapon/GenFalchion/Iron,/E/weapon/GenFalchion/Steel,\
		/E/weapon/jyenfalchion/Iron,/E/weapon/jyenfalchion/Steel,\
		/E/weapon/battleaxe/Iron,/E/weapon/jyenfalchion/Steel,\
		/E/weapon/warhammer/Iron,/E/weapon/warhammer/Steel,\
		/E/weapon/warhammer/Steel,\
		/E/weapon/Orecrestian_spear/Steel,/E/weapon/Orecrestian_spear/Silver,\
		/E/weapon/Orecrestian_spear/Oceronian,\
		/E/weapon/OCBroadsword/Steel,/E/weapon/OCBroadsword/Iron,/E/weapon/OCBroadsword/Silver,\
		/E/weapon/RelBroadsword/Steel,/E/weapon/RelBroadsword/Iron,/E/weapon/RelBroadsword/Silver,\
		/E/weapon/RelSpear/Steel,/E/weapon/RelSpear/Silver,\
		/E/weapon/RelLongsword/Steel,/E/weapon/RelLongsword/Iron,/E/weapon/RelLongsword/Silver,\
		/E/weapon/SFhalberd,\
		/E/weapon/PonCutlass/Iron,/E/weapon/PonCutlass/Steel,/E/weapon/PonCutlass/Silver,\
		/E/weapon/PonSaber/Iron,/E/weapon/PonSaber/Steel,/E/weapon/PonSaber/Silver,\
		/E/weapon/PonMachete/Iron,/E/weapon/PonMachete/Steel,/E/weapon/PonMachete/Silver,\
		/E/weapon/PonHatchet/Iron,/E/weapon/PonHatchet/Steel,/E/weapon/PonHatchet/Silver,\
		/E/weapon/Duskanwaraxe,\
		/E/weapon/LohrJyen/Steel,/E/weapon/LohrJyen/Silver,/E/weapon/war_Jyen/Steel,/E/weapon/war_Jyen/Silver,\
		/E/weapon/OCJyen/Steel,/E/weapon/OCJyen/Silver)

obj/furniture/container/rack/armor_rack/Andrinors_Forge
	owner="Andrinor's Forge" //this is the shop this shelf is for
	shop=1 //this allows players to add items from this container to a "cart"
	// armor_rack automatically spawns armor and restocks, so we no longer need the item stocking code here.
	stocktypes=list(\
		/E/shield/buckler/Iron,/E/shield/buckler/Steel,\
		/E/shield/Oreshield,\

		/E/footwear/boots/Iron,\
		/E/footwear/boots/Steel,\
		/E/footwear/boots/SFBoots,\
		/E/footwear/boots/Leath,\

		/E/cuirass/leath/Leath,/E/cuirass/leath/RelLeath,\
		/E/cuirass/leath/DarLeath,\
		/E/cuirass/scale/Iron,/E/cuirass/scale/Steel,\
		/E/cuirass/scale/OreScale,\
		/E/cuirass/scale/DarScale,\
		/E/cuirass/chain/Iron,/E/cuirass/chain/Steel,\
		/E/cuirass/plate/Iron,/E/cuirass/plate/Steel,\
		/E/cuirass/plate/OrePlate,\
		/E/cuirass/plate/RelPlate,\
		/E/cuirass/plate/SFPlate,\
		/E/cuirass/mantle/Jyen/Steel,\
		/E/cuirass/mantle/Jyen/Iron,\
		/E/cuirass/mantle/Jyen/Leath,\

		/E/greaves/leath/Leath,\
		/E/greaves/scale/Iron,/E/greaves/scale/Steel,\
		/E/greaves/chain/Iron,/E/greaves/chain/Steel,\
		/E/greaves/plate/Steel,/E/greaves/plate/Iron,\
		/E/greaves/plate/SFPlate,\
		/E/greaves/leg_guards/Jyen/Leath,\

		/E/pauldrons/Iron,/E/pauldrons/Steel,\
		/E/pauldrons/SFPaul,\
		/E/pauldrons/OCPaul, /E/pauldrons/OceronPaul,\

		/E/handwear/gauntlets/Iron,/E/handwear/gauntlets/Steel,\
		/E/handwear/gauntlets/SFgauntlets,\

		/E/headgear/helmet/Iron,/E/headgear/helmet/Steel,\
		/E/headgear/helmet/SFHelm,\
		/E/headgear/helmet/OreHelm,\
		/E/headgear/helmet/OceronHelm)
