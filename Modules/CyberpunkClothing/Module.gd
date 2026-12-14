extends Module

# Cyberpunk clothing line: six full outfits based on Matt's reference sheet.
# Sold by the laundry vendomat (SoldByUnderwearVendomat tag).
# Art in Models/ is placeholder: recoloured copies of the core Leather Jacket model.

func _init():
	id = "CyberpunkClothing"
	author = "MattLeo"

	items = [
		"res://Modules/CyberpunkClothing/Items/CyberNeonJacket.gd",
		"res://Modules/CyberpunkClothing/Items/CyberTechTank.gd",
		"res://Modules/CyberpunkClothing/Items/CyberUrbanHoodie.gd",
		"res://Modules/CyberpunkClothing/Items/CyberInterfaceShirt.gd",
		"res://Modules/CyberpunkClothing/Items/CyberStreetTee.gd",
		"res://Modules/CyberpunkClothing/Items/CyberSectorJacket.gd",
	]
