extends ItemBase

func _init():
	id = "CloneDNAScanner"

func getVisibleName():
	return "DNA scanner"

func getDescription():
	return "A single-use sequencer built from Ellis' notes. Give it a fresh sample of someone's cum, girlcum or breast milk and it stores their full DNA profile on the datapad. The scanner burns out in the process."

func getPossibleActions():
	return [
		{
			"name": "Scan a sample",
			"scene": "CloneScanScene",
			"description": "Pick a biological sample to read. Works on anything you're carrying, and on what's on or in you",
		},
	]

func getPrice():
	return 5

func canSell():
	return true

func canCombine():
	return true

func getItemCategory():
	return ItemCategory.Generic

func getInventoryImage():
	# Placeholder icon until custom art exists
	return "res://Images/Items/generic/chip.png"
