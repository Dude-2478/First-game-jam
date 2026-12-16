extends Node

enum NPC_level1 {NPC_1}
enum NPC_level2 {}
enum NPC_level3 {}

const NPC: Dictionary = {
	NPC_level1.NPC_1 : {'max_interest' : 10, 'clickable' : true, 'valuable' : 100, 'SPEED': 200}
}
