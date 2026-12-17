-- Shared HUD settings. Put your real IDs here (0 = not set yet).
return {
	GroupId = 0, GiftId = 0, -- 0 = demo: the group reward is given without checking membership
	GroupReward = {Cash = 10000, Spins = 3},
	FreeSpinEvery = 300, -- seconds between free spins
	-- Lucky wheel segments, clockwise from the top (must match the wheel picture)
	Wheel = {
		{Label = "150K Cash", Cash = 150000, Weight = 4},
		{Label = "100 Cash", Cash = 100, Weight = 30},
		{Label = "1K Cash", Cash = 1000, Weight = 30},
		{Label = "10K Cash", Cash = 10000, Weight = 24},
		{Label = "100K Cash", Cash = 100000, Weight = 12},
	},
	Daily = {{Cash = 1000}, {Spins = 1}, {Cash = 10000}, {Spins = 2}, {Cash = 50000}, {Spins = 3}, {Cash = 250000}},
	Time = {
		{At = 300, Cash = 1000}, {At = 900, Cash = 5000}, {At = 1800, Spins = 1},
		{At = 3600, Cash = 25000}, {At = 5400, Spins = 2}, {At = 7200, Cash = 100000}, {At = 10800, Cash = 500000},
	},
	-- Developer products (Kind = "Product") and game passes (Kind = "Pass").
	-- GiftId = a separate developer product used when buying this item as a gift for someone else.
	Products = {
		Cash1K = {Kind = "Product", Id = 0, GiftId = 0, Cash = 1000},
		Cash100K = {Kind = "Product", Id = 0, GiftId = 0, Cash = 100000},
		Cash1M = {Kind = "Product", Id = 0, GiftId = 0, Cash = 1000000},
		Cash10M = {Kind = "Product", Id = 0, GiftId = 0, Cash = 10000000},
		Spin2 = {Kind = "Product", Id = 0, GiftId = 0, Spins = 2},
		Spin5 = {Kind = "Product", Id = 0, GiftId = 0, Spins = 5},
		Spin10 = {Kind = "Product", Id = 0, GiftId = 0, Spins = 10},
		StarterPack = {Kind = "Product", Id = 0, GiftId = 0, Cash = 50000, Spins = 5},
		SecretPack = {Kind = "Product", Id = 0, GiftId = 0, Cash = 250000, Spins = 10},
		VIP = {Kind = "Pass", Id = 0, GiftId = 0},
		Teleporter = {Kind = "Pass", Id = 0, GiftId = 0},
		x2Speed = {Kind = "Pass", Id = 0, GiftId = 0},
		-- ShopMenu items (Price = number shown on the card)
		Spins1 = {Kind = "Product", Id = 0, GiftId = 0, Price = 19, Spins = 1, Label = "1 Spin"},
		Spins3 = {Kind = "Product", Id = 0, GiftId = 0, Price = 179, Spins = 3, Label = "3 Spins"},
		Spins10 = {Kind = "Product", Id = 0, GiftId = 0, Price = 879, Spins = 10, Label = "10 Spins"},
		Spins50 = {Kind = "Product", Id = 0, GiftId = 0, Price = 1279, Spins = 50, Label = "50 Spins"},
		Cash24K = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Cash = 24000, Label = "24K Cash"},
		Cash200K = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Cash = 200000, Label = "200K Cash"},
		Cash800K = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Cash = 800000, Label = "800K Cash"},
		Cash4M = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Cash = 4000000, Label = "4M Cash"},
		Cash8M = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Cash = 8000000, Label = "8M Cash"},
		Speed1 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+50M Speed"},
		Speed2 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+150M Speed"},
		Speed3 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+300M Speed"},
		Speed4 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+700M Speed"},
		Speed5 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+1.5B Speed"},
		Speed6 = {Kind = "Product", Id = 0, GiftId = 0, Price = 199, Label = "+3B Speed"},
		x2Growth = {Kind = "Pass", Id = 0, GiftId = 0, Price = 199, Label = "x2 Growth"},
		x2Money = {Kind = "Pass", Id = 0, GiftId = 0, Price = 199, Label = "x2 Money"},
	},
}

