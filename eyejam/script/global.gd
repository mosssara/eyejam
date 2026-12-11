extends Node

var passer = {
	"god": "",
	"blood_type":"",
	"blood_color": "",
	"rank": "",
	"true": ""
}
var god = ["The Anicient Tide","The Distant One","The Old Tree"]
var atrank = ["The Deep", "The Eye", "The Beak"]
var attype = ["s","o"]
var otrank = ["The Branch", "The Stem", "The Root"]
func random_passer():
	if randi_range(0,1):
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
	else: #fake member
		passer["god"] = god.pick_random()
		passer["true"] = "false"
		
