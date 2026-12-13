extends Node

var passer = {
	"god": "",
	"blood_type":"",
	"blood_color": "",
	"rank": "",
	"true": ""
}
var score = 0
var strike = 0
var passer_movement = 0
var passer_state = false
var knifed = false
var god = ["The Anicient Tide","The Distant One","The Old Tree"]
var atrank = ["The Deep", "The Eye", "The Beak"]
var attype = ["s","o"]
var otrank = ["The Branch", "The Stem", "The Root"]
var key = ["blood_type","blood_color","rank"]
func random_passer():
	passer["god"] = god.pick_random()
	passer["true"] = "true"
	match passer["god"]:
		"The Anicient Tide":
			passer["blood_type"] = attype.pick_random()
			passer["blood_color"] = "???"
			passer["rank"] = atrank.pick_random()
		"The Distant One":
			passer["blood_type"] = "???"
			passer["blood_color"] = "grey"
			passer["rank"] = "None"
		"The Old Tree":
			passer["blood_type"] = "???"
			passer["blood_color"] = "green"
			passer["rank"] = otrank.pick_random()
	if randi_range(0,1):
		passer["true"] = "false"
		var error = key.pick_random()
		
		match error:
			"blood_type":
				if passer["god"] != "The Anicient Tide":
					passer["blood_type"] = ["d","a","b","g"].pick_random()
				else:
					passer["blood_type"] = ["d","a","b","g"].pick_random()
			"blood_color":
				if passer["god"] == "The Anicient Tide":
					passer["blood_color"] = ["grey","green"].pick_random()
				elif passer["god"] == "The Distant One":
					passer["blood_color"] = ["???","green"].pick_random()
				else:
					passer["blood_color"] = ["???","grey"].pick_random()
			"rank":
				if passer["god"] == "The Anicient Tide":
					passer["rank"] = ["The Branch", "The Stem", "The Root","???","???","The Tooth","The Limb"].pick_random()
				elif passer["god"] == "The Distant One":
					passer["rank"] = ["The Branch", "The Stem", "The Root","The Deep", "The Eye", "The Beak","The Dead","The Far"].pick_random()
				else:
					passer["rank"] = ["The Deep", "The Eye", "The Beak","???","???","The Tree","The Leaf"].pick_random()
		print("error:",error)
