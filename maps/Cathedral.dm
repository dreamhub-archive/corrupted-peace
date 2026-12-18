map/generator/Cathedral
	floors=3
	interior=1
	mainmap=0
	lighting=2

map/building/accessory/cathedral
	icon='cathedralin.dmi'
	texture="rough"
	layer=5.1

// Stained-glass definitions
map/lightbeam
	cathedral
		icon='cathedralsglass.dmi'
		distance=2
		startintensity=3
		window1
			icon_state="window1;"
			_x=2
			_y=2
			dir=2
			distance=0
		window2
			icon_state="window2;"
			_x=2
			_y=3
			dir=2
			distance=3
		window3
			icon_state="window3;"
			_x=1
			_y=1
			dir=2
			distance=0
		window4a
			icon_state="window4;"
			_x=2
			distance=0
			dir=9
		window4b
			icon_state="window4b;"
			_x=1
			distance=1
			dir=9
			layer=5.2
		window4c
			icon_state="window4c;"
			_x=2
			distance=4
			dir=9
			layer=11.5

		window5a
			icon_state="window5;"
			_x=2
			distance=0
			dir=5
		window5b
			icon_state="window5b;"
			_x=1
			distance=1
			dir=5
			layer=5.2
		window5c
			icon_state="window5c;"
			_x=2
			distance=4
			dir=5
			layer=11.5



obj/furniture/Cathedral
	light
		icon='cathedrallights.dmi'
		parent_type=/obj/furniture/light
		tall_candle
			name="tall candle"
			icon_state="candle"
			intensity=4
			increment=1
			stopdirs=1
			pixel_y=10
