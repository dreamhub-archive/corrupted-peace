#include <lostrealm/dfengine/Dream Forge.dme>
#define DEBUG
#define DEBUGVERBS 1 // Set this to 1 to enable a bunch of debugging commands
world
	name="The Lost Realm: Corrupted Peace"
	hub="LostRealm.DreamForge"
	status="Corrupted Peace"
	maxx=120
	maxy=120
	New()
		//A DF day's weather forecast is divided into 4 major time periods, when the day starts
		//the system goes through each of the four and randomly selects a type of weather to aim
		//for at that time period.  The chances of any given kind of weather appearing in this
		//area during one of these time periods are defined below.  They should add up to 100
		//or at least close enough that the system won't care.
		forecast["morning"]=list("clear"=40,"cloudy"=20,"overcast"=10,"sprinkle"=6,"drizzle"=5,\
			"shower"=4,"rain"=3,"downpour"=2,"light fog"=5,"medium fog"=3,"heavy fog"=2)
		forecast["mid-day"]=list("clear"=40,"cloudy"=20,"overcast"=10,"sprinkle"=10,"drizzle"=8,\
			"shower"=6,"rain"=4,"downpour"=2)
		forecast["evening"]=list("clear"=40,"cloudy"=20,"overcast"=10,"sprinkle"=10,"drizzle"=8,\
			"shower"=6,"rain"=4,"downpour"=2)
		forecast["night"]=list("clear"=40,"cloudy"=20,"overcast"=10,"sprinkle"=6,"drizzle"=5,\
			"shower"=4,"rain"=3,"downpour"=2,"light fog"=5,"medium fog"=3,"heavy fog"=2)

		//Here you can choose the basic time slots used by the engine and how many hours a given time lasts
		//Default is given below--these are the only values the engine accepts here
		//Just uncomment these 3 lines to enable an alternative schedule.
		//times=list(
		//	DAWN=1,EMORN=1,MMORN=2,LMORN=2,NOON=1,EAFT=1,MAFT=2,LAFT=2,EVEN=2,\
		//	EENITE=1,MENITE=1,LENITE=2,MIDN=1,ELNITE=2,MLNITE=2,LLNITE=1)

		crimes=list("breakingentering"=1,"tresspassing"=1,"shoplifting"=1,"burglary"=1,\
		"robbery"=1,"smuggling"=1,"extortion"=1,"bribery"=1,"murder"=1,"assault"=1,"publicnudity"=1)

		colorsyns.Add(list("examplealias" = "black", "cave" = "dark muted umber", "beams" = "dark red"))


		// Use this list to set the ratios for random NPC races (in percentages)
		racialbuild=list("Orecrestian"=68,"Relforsian"=10,"Ajyendar"=4,"Lohrian"=4,"Darodinese"=4,"Human"=6,"Sharnean"=2,"Tsïradhel"=1,"Maraq"=1)

		// Set non-zero to disable edge ripples (initial load boost)
		disableripples = 1

		..()
//The crimes list is not currently used.
//Punishable offenses in this area will be defined above, some may have different settings
//Here are some possible choices and brief explanations:
//"breakingentering"--like tresspassing, but more extreme because it entails picking locks,
//		breaking-in doors, or otherwise bypasing security measures to enter a restricted area
//"tresspassing"--entering private or restricted areas, like people's houses or the castle
//		treasury
//"shoplifting"--stealing from a store; differs from burglary in that it isn't actually
//		stealing until they've left the area
//"burglary"--stealing from private property, like the chest in a person's room
//"robbery"--stealing items off of another person...may need to differentiate this from pickpocketing
//"smuggling"--bringing "contraban" into this area from another
//"extortion"--
//"bribery"--giving money to an official in return for certain services
//"assault"--unlawfully attacking someone
//"murder"--unlawfully killing someone
//"intoxication"--set to 1 for no alcohol consumption, 2 to make drunkeness illegal,
//		3 to make passing out from drink illegal.
//"narcotics"--
//"contraban"--set to a list of object that will be illegal to possess
//"gambling"--cards, dice, horses, or whatever players might place bets on
//"racketeering"--
//"conspiracy"--
//"vandalism"--
//"disprespect"--
//"profanity"--
//"racism"--
//"vagrancy"--
//"begging"--
//"arson"--
//"cannibalism"--
//"animalmistreatment"--
//"mutiny"--
//"publicnudity"--when set to 1, this means no nudity; when set to 2, this means no running
//		around in just your underwear either.
client/preload_rsc = "http://209.20.77.17/CorruptedPeace_rsc.zip"
PC
	Join()
		var/atom/t=Locate(misc["savex"],misc["savey"],misc["savez"])
		// These verbs are for testing and debugging.
		if(DEBUGVERBS&&src.ckey=="lordraven")
			verbs+=typesof(/mob/host/proc)
		var/map/generator/loadtomap = locate(misc["savez"])
		if(!t||!misc["savex"]||!misc["savey"]||!misc["savez"]||(!loadtomap||!loadtomap.mainmap))
			t=null
			t=locate(/map/start)
			if(!t){world<<"You must place a /map/start object as a default starting location.";del src}
			if(t:z in exteriors)
				see_invisible=1
				invisibility=1
			else
				see_invisible=t.invisibility
				invisibility=t.invisibility
			layer=t:layer
			t=t:loc
		loc=t
		client.eye=src
		Adjust()
		world<<"<FONT COLOR=#FFFF00>[src] has entered the Lost Realm."
	Leave()
		world<<"<FONT COLOR=#FFFF00>[src] has left the Lost Realm."


// These verbs are for testing and debugging.  They are not accessible by default.
mob/host/proc
	Send_File(i as file)
		set name = ".SendFile"
		var/list/f[]=list()
		for(var/mob/p in world)
			if(p.client)
				f+=p
		var/mob/M=input("Who do you wish to send this file to?","Send File") in f
		M << i
	Change_Weather(w as text)
		Changeweather(w)
		TimeWeatherControl:weather=w
	Set_Time(n as num) //must enter # between 1 and 16
		set name =".SetTime"
		TimeWeatherControl:time=n-1
		TimeWeatherControl:timewait=world.time
	ObjCount()
		var/n=0
		for(var/atom/movable/o in world)
			n++
		usr<<"[n]/65535 ([n/65535*100]% used)"
	ObjList()
		var/list/l[]=new()
		var/n
		for(var/atom/movable/o in world)
			if(istype(o,/image))
				l["Images"]++
			else if(istype(o,/E))
				l["Equipment"]++
			else if(istype(o,/map))
				l["Map Objects"]++
			else if(istype(o,/obj/skill))
				l["Skills Objects"]++
			else if(istype(o,/HUD))
				l["HUD Objects"]++
			else if(istype(o,/mob))
				l["Mobs"]++
			else
				l["Misc"]++
			n++
		usr<<"[n]/65535 ([n/65535*100]% used)"
		for(var/v in l)
			usr<<"[v]: [l[v]] ([l[v]/n*100]% of total, [l[v]/65535*100]% of limit)"
	SkillList()
		for(var/obj/skill/technique/t)
			if(findtext("[t.type]","proficient"))
				usr<<"[t];[t.type];[t.tag]"
	HUDList()
		var/list/l[]=new()
		var/n
		for(var/HUD/o in world)
			if(!("[o.type]" in l))
				l["[o.type]"]=list()
			l["[o.type]"]++
			n++
		for(var/v in l)
			usr<<"[v]: [l[v]] ([l[v]/n*100]% of total, [l[v]/65535*100]% of limit)"
	MiscList()
		var/list/l[]=new()
		var/n
		for(var/atom/movable/o in world)
			if(istype(o,/image))
				n++
			else if(istype(o,/E))
				n++
			else if(istype(o,/map))
				n++
			else if(istype(o,/HUD))
				n++
			else if(istype(o,/mob))
				n++
			else
				if(!("[o.type]" in l))
					l["[o.type]"]=list()
				l["[o.type]"]++
				n++
		for(var/v in l)
			usr<<"[v]: [l[v]] ([l[v]/n*100]% of total, [l[v]/65535*100]% of limit)"
	ListCount()
		var/n=0
		var/totallen=0
		for(var/list/l)
			n++
			totallen+=l.len
		usr<<"[n] lists (average length: [totallen/n])"
	TurfCount()
		var/n=0
		for(var/turf/l)
			n++
		usr<<"[n]/65535 ([n/65535*100]% used) across [world.maxz] z levels"
	PFCount()
		var/n=0
		for(var/PF/Fake_Turf/FT)
			n++
		usr<<"[n]/65535 ([n/65535*100]% used)"
//	StringCount()
//		usr<<"accessibleTurfs: [accessibleTurfs.len]/65535 ([accessibleTurfs.len/65535*100]% used)"
//		for(var/v in accessibleTurfs)
//			var/list/L=accessibleTurfs[v]
///			usr<<"[v]: [L.len]/65535 ([L.len/65535*100]% used)"
		//usr<<"locTurfs: [locTurfs.len]/65535 ([locTurfs.len/65535*100]% used)"
	CheckAccessible()
		var/atom/a=GetAccess(dir,x,y,z,GetFloor())
		usr<<"Stairs: [usr.misc["stairs"]];[GetFloor()];[stairchanges["f[GetFloor()]x[x]y[y]z[z]d[dir]cstairs"]];[stairchanges["f[GetFloor()]x[x]y[y]z[z]d[dir]c"]]"
		if(a)
			usr<<"Turfs([dir];[z];[GetFloor()];[y%50])(x[x]y[y])=[a];[a.type];[a.x-x];[a.y-y]"
		a=GetAccess(dir,x,y,z,GetFloor(),"stairs")
		if(a)
			usr<<"Turfs([dir];[z];[GetFloor()];[x%50])(x[x]y[y]stairs)=[a];[a.type];[a.x-x];[a.y-y]"
		a=GetAccess(dir,x,y,z,GetFloor()-1,"stairs")
		if(a)
			usr<<"-1Turfs([dir];[z];[GetFloor()-1];[x%50])(x[x]y[y]stairs)=[a];[a.type];[a.x-x];[a.y-y]"
		a=GetAccess(dir,x,y,z,GetFloor()-2,"stairs")
		if(a)
			usr<<"-2Turfs([dir];[z];[GetFloor()-2];[x%50])(x[x]y[y]stairs)=[a];[a.type];[a.x-x];[a.y-y]"
		usr<<"Your layer is [layer]"
	CheckShades()
		usr<<"[loc.type];[loc.lighting]"
		for(var/map/m in usr.loc)
			usr<<"[m.type];[m.lighting];[m.primarypiece];[m.shadelayer];[m.layer]"
	CheckInvisibility()
		usr<<"[GetFloor()];[invisibility];[see_invisible]"
	OverlayStats()
		var/n=0
		for(var/v in underlays+overlays)
			n++
		usr<<"[n];[icons.len]"
	GetAutoJoin()
		for(var/map/m in loc)
			usr<<"[m.name]--[m.type]:[m.layer];[m.autojoin]"
		if(istype(loc,/turf/map)) usr<<"[loc.name]--[loc.type]:[loc.layer];[loc:autojoin]"
	ListSkills()
		if(host)
			for(var/v in skills)
				usr<<"[v];[skills[v]]"
	PathNodes()
		var/vv=0
		var/vy=0
		for(var/PF/Path/P)
			vv++
		for(var/PF/Node/N)
			vy++
		usr<<"[vv];[vy]"
	BigNumber()
		usr<<bignumber
	Show_Code(mob/target as null|mob in world)
		var/code = input(src, "Enter your code.", "ShowCode") as null|message
		if(code == null) return 0
		var/html1 = {"<html> <head> <title>"}
		var/html2 = {"</title> </head> <body> <pre>[html_encode(code)]</pre> </body> </html>"}
		if(!target)
			world<<browse(html1 + "Public ShowCode from [key]." + html2,"window=showcode_from_[ckey]")
		else if(target==src)
			src<<browse(html1 + "Private ShowCode." + html2,"window=showcode_from_[ckey]")
		else
			target<<browse(html1 + "Private ShowCode for [target.key]." + html2,"window=showcode_to_[ckey]")
		return 1
	MapOffset(msg as text)
		var/obj/targ=locate(msg)
		if(targ)
			usr<<offsety["[z]:[targ.z]"]
			usr<<offsetx["[z]:[targ.z]"]
	ListMobs()
		for(var/mob/MM in world)
			usr<<"[MM.name] - [MM.type]"
	GiveCombat(PC/target as null|mob in world)
		if(target.client)
			for(var/HUD/base/cursor/bb in world)
				target.client.screen+=bb
	TakeCombat(PC/target as null|mob in world)
		if(target.client)
			for(var/HUD/base/cursor/bb in world)
				target.client.screen-=bb
			target.client.cursormode="Interaction"
			target.client.mouse_pointer_icon='cursor.dmi'
	CleanUp()
		for(var/mob/animal/rabbit/RR)
			del RR
		for(var/vv in BNG)
			BNG.Remove(vv)
			del vv

	CreateRabbit()
		var/mob/animal/rabbit/RR = new(loc)
		RR.layer=layer
		RR.invisibility=invisibility
		RR.see_invisible=see_invisible
		RR.Adjust()
	IncSkill(PC/target as null|mob in world, msg as text, nn as num)
		target.incSkill(msg,nn)

	SetSkill(PC/target as null|mob in world, skill as text, amnt as num)
		if(target&&skill&&amnt>0)
			skills["[skill]"]=0
			target.incSkill(skill,amnt)

	IconList()
		usr<<"IL:[iconlist.len]"
	TextureList()
		usr<<"TL:[texturelist.len]"
	ClearIcons()
		iconlist = new /list()
	ClearTextures()
		texturelist = new /list()

	PathCount()
		var/nn = 0
		var/mm = 0
		for(var/PF/Path/PP)
			nn++
		for(var/PF/Node/NN)
			mm++
		usr<<"[nn] Paths; [mm] Nodes"

