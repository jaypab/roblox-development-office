-- Icon = the item's own image. FX are still cropped from the sheet (rect = {x, y, width, height} in sheet pixels).
-- Cards are built from the Shop Cart FX button parts; Style sets their colours.
-- Weight = how often it lands (higher = more common).
return {
 Sheet = "rbxassetid://103192850798425",
 Rewards = {
  {Id = "Cash", Name = "CASH", Weight = 40, Colour = Color3.fromRGB(90, 255, 120),
   Style = {Base = Color3.fromRGB(12, 110, 45), Top = Color3.fromRGB(120, 255, 150), Bottom = Color3.fromRGB(20, 140, 60), RingA = Color3.fromRGB(40, 220, 100), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://115852657178977", FX = {46, 558, 128, 100}},
  {Id = "Gift", Name = "GIFT", Weight = 28, Colour = Color3.fromRGB(255, 90, 140),
   Style = {Base = Color3.fromRGB(150, 15, 75), Top = Color3.fromRGB(255, 140, 190), Bottom = Color3.fromRGB(200, 30, 100), RingA = Color3.fromRGB(255, 60, 150), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://99800639685368", FX = {233, 560, 141, 92}},
  {Id = "DarkSword", Name = "DARK SWORD", Weight = 15, Colour = Color3.fromRGB(255, 60, 60),
   Style = {Base = Color3.fromRGB(150, 10, 18), Top = Color3.fromRGB(255, 0, 0), Bottom = Color3.fromRGB(255, 255, 255), RingA = Color3.fromRGB(255, 26, 30), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://110085353021953", FX = {594, 558, 191, 104}},
  {Id = "Crystal", Name = "CRYSTAL", Weight = 10, Colour = Color3.fromRGB(190, 110, 255),
   Style = {Base = Color3.fromRGB(75, 20, 160), Top = Color3.fromRGB(205, 140, 255), Bottom = Color3.fromRGB(95, 30, 190), RingA = Color3.fromRGB(170, 80, 255), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://137332432026017", FX = {842, 558, 145, 96}},
  {Id = "MysteryBox", Name = "MYSTERY BOX", Weight = 7, Colour = Color3.fromRGB(255, 205, 60),
   Style = {Base = Color3.fromRGB(175, 95, 0), Top = Color3.fromRGB(255, 230, 100), Bottom = Color3.fromRGB(235, 140, 0), RingA = Color3.fromRGB(255, 200, 40), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://85979321646554", FX = {420, 558, 128, 96}},
  {Id = "MagicPotion", Name = "MAGIC POTION", Weight = 20, Colour = Color3.fromRGB(90, 230, 255),
   Style = {Base = Color3.fromRGB(0, 110, 140), Top = Color3.fromRGB(110, 235, 255), Bottom = Color3.fromRGB(0, 160, 210), RingA = Color3.fromRGB(40, 220, 255), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://77077105501840", FX = {842, 558, 145, 96}, FXTint = Color3.fromRGB(120, 230, 255)},
  {Id = "MysteryCube", Name = "MYSTERY CUBE", Weight = 9, Colour = Color3.fromRGB(100, 160, 255),
   Style = {Base = Color3.fromRGB(15, 45, 150), Top = Color3.fromRGB(120, 170, 255), Bottom = Color3.fromRGB(30, 80, 220), RingA = Color3.fromRGB(60, 130, 255), RingB = Color3.new(1, 1, 1)},
   Icon = "rbxassetid://113188932843393", FX = {842, 558, 145, 96}, FXTint = Color3.fromRGB(110, 170, 255)},
 },
}

