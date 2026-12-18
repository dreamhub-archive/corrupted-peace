//DO NOT ALTER THIS FILE!  This is to be used as an example.  You may include this
//in your area and use the Default Light furniture;
//create files like this to define your own furniture sets

//Share custom furniture sets with other devs; they add diversity and realism.

obj/furniture
	Default_Light //give your furniture a different set name here; the remaining names may stay
		endtable
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/endtable
		winerack
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/winerack
		counter
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/counter
		chair
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/chair
			//these lines create the other 3 dirs; include these lines on all chairs
			north{dir=1;layer=5;pixel_y=-3}
			east{dir=4;pixel_x=-12;pixel_y=5}
			west{dir=8;pixel_x=12;pixel_y=5}
		table
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/table
		endtable
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/endtable
		winerack
			icon='defaultlt.dmi'
			parent_type=/obj/furniture/winerack
			l{icon_state="winerackl"}
			r{icon_state="winerackr"}
