extends Node2D


# =========================
# CONNECT NODES
# =========================

# @onready means:
# "wait until scene is loaded"

@onready var Background = $CanvasLayer/TextureRect

@onready var character = $CanvasLayer2/Control/char1/AnimatedSprite2D

@onready var name_label = $CanvasLayer2/dialog/nama/Label

@onready var dialogue_label = $CanvasLayer2/dialog/dialog/RichTextLabel

#@onready var audio_player = $AudioStreamPlayer


# =========================
# DIALOGUE DATA
# =========================

# Array = list of dialogue

var dialogue = [

	{
		"name": "NARRATION",
		"text": "The sound of an alarm rings loudly through Arka's room."
	},

	{
		"name": "ARKA",
		"text": "Ahh... so loud..."
	},

	{
		"name": "NARRATION",
		"text": "Arka ignores the alarm and falls back asleep."
	},

	{
		"name": "NARRATION",
		"text": "Moments later, he suddenly wakes up in panic."
	},

	{
		"name": "ARKA",
		"text": "Shit, I overslept!"
	}

]


# Tracks current dialogue line
var current_line = 0


# =========================
# READY FUNCTION
# =========================

# Runs automatically when scene starts

func _ready():

	# Load background image
	Background.texture = load("res://latar/Pixel Cozy Dark Room_.jpg")

	# Load alarm sound
	#audio_player.stream = load("res://sfx/alarm.mp3")

	# Play alarm
	#audio_player.play()

	# Show first dialogue
	show_dialogue()


# =========================
# SHOW DIALOGUE FUNCTION
# =========================

func show_dialogue():

	# Check if dialogue still exists
	if current_line < dialogue.size():

		# Set speaker name
		name_label.text = dialogue[current_line]["name"]

		# Set dialogue text
		dialogue_label.text = dialogue[current_line]["text"]


		# Stop alarm after Arka wakes up
		#if current_line == 1:
			#audio_player.stop()

	else:

		# End scene
		end_scene()


# =========================
# INPUT FUNCTION
# =========================

# Detect keyboard input

func _input(event):

	# Left mouse click
	if event is InputEventMouseButton:

		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:

			current_line += 1
			show_dialogue()


# =========================
# END SCENE
# =========================

func end_scene():

	name_label.text = ""

	dialogue_label.text = "End of Scene 1"

	# Change scene later
	# get_tree().change_scene_to_file("res://scene2.tscn")
