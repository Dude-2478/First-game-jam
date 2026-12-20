extends CanvasModulate

signal daytime_change(time_of_day)

@onready var day_night_symbol := $DayNightCycleUI/TextureRect
@onready var time := $DayNightCycleUI/Time

@export var hours_per_daytime: int = 24
@export var hours_per_nighttime: int = 24

@export var seconds_per_hour: float = 10.0
@export var starting_hour: int = 6

@export var day_color: Color = Color(1,1,1)
@export var night_color: Color = Color(0.1, 0.1,0.2)

var time_in_hours: float = 0.0
var total_day_length: float = 24.0

var time_of_day := true

func _ready():
	time_in_hours = fmod(starting_hour, total_day_length)

func _process(delta: float):
	time_in_hours += delta / seconds_per_hour
	time_in_hours = fmod(time_in_hours, total_day_length)
	
	var blend_factor: float = 0.0
	
	if time_in_hours < hours_per_daytime:
		var t = time_in_hours / hours_per_daytime
		blend_factor = sin(t * PI )
		
	else:
		var t = (time_in_hours - hours_per_daytime) / hours_per_nighttime
		blend_factor = sin(t * PI)
		
	
	if time_in_hours >= 6 and time_in_hours <= 18: 
		if time_of_day != true:
			time_of_day = true
			$DayNightCycleUI/TextureRect.texture = load("res://textures/sun (2).png")
			daytime_change.emit(time_of_day)
	else:
		if time_of_day != false:
			$DayNightCycleUI/TextureRect.texture = load("res://textures/moon.png")
			time_of_day = false
			daytime_change.emit(time_of_day)
	
	
	color = night_color.lerp(day_color, blend_factor)
	
	time.text = str(int(time_in_hours)) + ":" + str(int((time_in_hours - int(time_in_hours)) * 60))
	
