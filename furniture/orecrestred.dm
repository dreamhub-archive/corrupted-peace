//DO NOT ALTER THIS FILE!  This is to be used as an example.  You may include this
//in your area and use the Orecrest Red furniture (maybe for some rich nobles who
//can afford to import nice furniture from Orecrest)
//create files like this to define your own furniture sets

//Share custom furniture sets with other devs; they add diversity and realism.

obj/furniture
	icon='default.dmi' //this line was just to get it to include the default set with the
	//CP source (you don't need to define that in your own furniture set).
	//Use that as your base; rename it and edit to your heart's content

	Orecrest_Red //give your furniture a different set name here; the remaining names may stay
		screen
			icon='orecrestred.dmi'//because we define the parent_type, we have to
			//define the icon in each one (but not the icon_state unless we aren't
			//using the default from the originals)
			parent_type=/obj/furniture/screen
			//by using parent_type we can keep all
			//sets under the same group name while
			//still treating them as that type of furniture,
			//allowing you to easily co-ordinate
			//your room themes!
		endtable
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/endtable
		winerack
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/winerack
		counter
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/counter
		chair
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/chair
			//these lines create the other 3 dirs; include these lines on all chairs
			north{dir=1;layer=5;pixel_y=-3}
			east{dir=4;pixel_x=-12;pixel_y=5}
			west{dir=8;pixel_x=12;pixel_y=5}
		bench
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/chair/bench
			north{dir=1;layer=5;pixel_y=-3;stopdirs=2}
		table
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/table
		endtable
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/endtable
		winerack
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/winerack
			l{icon_state="winerackl"}
			r{icon_state="winerackr"}
		light
			icon='orecrestred.dmi'
			parent_type=/obj/furniture/light
			wall_sconce
				icon_state="wall sconce"
				intensity=3
				increment=1
