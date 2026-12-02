function scr_weaponinfo(argument0) //gml_Script_scr_weaponinfo
{
	amessage1temp = "";
    weaponchar1temp = false; // Kris
	weaponchar2temp = false; // Susie
	weaponchar3temp = false; // Ralsei
	weaponchar4temp = false; // Noelle
	weaponchar5temp = false; // Toriel
    weaponnametemp = stringsetloc(" ")
    switch argument0
    {
        case " ":
            weaponnametemp = stringsetloc(" ")
            global.weapondesctemp = stringsetloc(" ")
            amessage2temp = stringsetloc(" ")
            amessage3temp = stringsetloc(" ")
            amessage4temp = stringsetloc(" ")
			amessage5temp = stringsetloc(" ")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 0
            weaponstyletemp = " "
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
             global.weaponabilitytemp = " "
            global.weaponabilityicontemp = spr_symbol_mini_empty;
            global.weaponicontemp = spr_symbol_mini_empty;
            global.value = 0
            break
        case "Wood Blade":
            weaponnametemp = stringsetloc("Wood Blade")
            global.weapondesctemp = stringsetloc("A wooden practice blade with a carbon- reinforced core.")
            amessage2tempt = stringsetloc("... You have a SWORD!?")
            amessage3temp = stringsetloc("That's yours, Kris...")
            amessage4temp = stringsetloc("(It has bite marks...)")
			amessage5temp = stringsetloc("It's quite sharp")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 60
            break
        case "Mane Ax":
            weaponnametemp = stringsetloc("Mane Ax")
            global.weapondesctemp = stringsetloc("Beginner's ax forged from the mane of a dragon whelp.")
            amessage2temp = stringsetloc("I'm too GOOD for that.")
            amessage3temp = stringsetloc("Ummm... it's a bit big.")
            amessage4temp = stringsetloc("It... smells nice...")
			amessage5temp = stringsetloc("Very heavy")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_axe
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 80
            break
        case "Red Scarf":
            weaponnametemp = stringsetloc("Red Scarf")
            global.weapondesctemp = stringsetloc("A basic scarf made of lightly magical fiber.")
            amessage2temp = stringsetloc("No. Just... no.")
            amessage3temp = stringsetloc("Comfy! Touch it, Kris!")
            amessage4temp = stringsetloc("Huh? No, I'm not cold.")
	        amessage5temp = stringsetloc("It's best if you keep it")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 100
            break
        case "EverybodyWeapon":
            weaponnametemp = stringsetloc("EverybodyWeapon")
            global.weapondesctemp = stringsetloc("It felt right for everyone.")
            amessage2temp = stringsetloc("Uhhh... Ok.")
            amessage3temp = stringsetloc("A perfect fit!")
            amessage4temp = stringsetloc("Wh... what is this?")
			amessage5temp = stringsetloc("Thank you my child")			
            global.weaponattemp = 12
            global.weapondftemp = 6
            global.weaponmagtemp = 8
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = true
            weaponchar3temp = true
            weaponchar4temp = true
			weaponchar5temp = true
            global.weaponicontemp = 0
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 150
            break
        case "Spookysword":
            weaponnametemp = stringsetloc("Spookysword")
            global.weapondesctemp = stringsetloc("A black-and-orange sword with a bat hilt.")
            amessage2temp = stringsetloc("Ugh, it's too small!")
            amessage3temp = stringsetloc("Oh, it's too scary!")
            amessage4temp = stringsetloc("(It's kinda cool...)")
			amessage5temp = stringsetloc("Too spoky for this old lady")
            global.weaponattemp = 2
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Spookiness UP")
            global.value = 200
            break
        case "Brave Ax":
            weaponnametemp = stringsetloc("Brave Ax")
            global.weapondesctemp = stringsetloc("A glossy ax from a block warrior. Suitable for heroes.")
            amessage2temp = stringsetloc("Well, if I have to.")
            amessage3temp = stringsetloc("It's a bit too heavy...")
            amessage4temp = stringsetloc("(W-wow, what presence...)")
			amessage5temp = stringsetloc("Why do you have this Kris?")
            global.weaponattemp = 2
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = true
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_axe
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Guts Up")
            global.value = 150
            break
        case "Devilsknife":
            weaponnametemp = stringsetloc("Devilsknife")
            global.weapondesctemp = stringsetloc("Skull-emblazoned scythe-ax. Reduces Rudebuster's cost by 10")
            amessage2temp = stringsetloc("Let the games begin!")
            amessage3temp = stringsetloc("It's too, um, evil.")
            amessage4temp = stringsetloc("...? It smiled at me?")
			amessage5temp = stringsetloc("KRIS THROW IT AWAY THIS INSTANT")
            global.weaponattemp = 5
            global.weapondftemp = 0
            global.weaponmagtemp = 4
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = true
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_axe
            global.weaponabilityicontemp = spr_symbol_mini_down
             global.weaponabilitytemp = stringsetloc("Buster TP DOWN")
            global.value = 0
            break
        case "Trefoil":
            weaponnametemp = stringsetloc("Trefoil")
            global.weapondesctemp = stringsetloc("Mossy rapier with a clover emblem. Increases $ found by 5%.")
            amessage2temp = stringsetloc("That tacky thing? No!")
            amessage3temp = stringsetloc("Not my shade of green...")
            amessage4temp = stringsetloc("Okay! ...? What do you mean, unused!?")
			amessage5temp = stringsetloc("My child this item is unused")
            global.weaponattemp = 4
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Money Earned UP")
            global.value = 250
            break
        case "Ragger":
            weaponnametemp = stringsetloc("Ragger")
            global.weapondesctemp = stringsetloc("A rugged scarf that cuts enemies like a dagger.")
            amessage2temp = stringsetloc("Ow! That can't be comfy!")
            amessage3temp = stringsetloc("Feels prickly... Nice!")
            amessage4temp = stringsetloc("Ouch! ... kind of nice")
			amessage5temp = stringsetloc("Kris, don't wear it")
            global.weaponattemp = 2
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 200
            break
        case "DaintyScarf":
            weaponnametemp = stringsetloc("DaintyScarf")
            global.weapondesctemp = stringsetloc("Delicate scarf that increases healing power but has no attack.")
            amessage2temp = stringsetloc("IT'S MADE OF DOILIES!")
            amessage3temp = stringsetloc("I'll protect everyone!")
            amessage4temp = stringsetloc("S-stop covering me with it!")
			amessage5temp = stringsetloc("I like this scarf.")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 2
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Fluffiness UP")
            global.value = 200
            break
        case "TwistedSwd":
            weaponnametemp = stringsetloc("TwistedSwd")
            global.weapondesctemp = stringsetloc("A strange blade")
            amessage2temp = stringsetloc("... uhh, looks bad.")
            amessage3temp = stringsetloc("It's like a spiral.")
            amessage4temp = stringsetloc("It's... kind of scary...")
			amessage5temp = stringsetloc("kris?")
            global.weaponattemp = 16
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_debuff
             global.weaponabilitytemp = stringsetloc("Trance")
            global.value = 1
            break
        case "SnowRing":
            weaponnametemp = stringsetloc("SnowRing")
            global.weapondesctemp = stringsetloc("A ring with the emblem of the snowflake")
            amessage2temp = stringsetloc("Smells like Noelle")
            amessage3temp = stringsetloc("Are you... proposing?")
            amessage4temp = stringsetloc("(Thank goodness...)")
			amessage5temp = stringsetloc("Is that Noelle's?")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_ring
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 100
            break
        case "ThornRing":
            weaponnametemp = stringsetloc("ThornRing")
            global.weapondesctemp = stringsetloc("Wearer takes damage from pain Reduces the TP cost of ice spells")
            amessage2temp = stringsetloc("A torture device?")
            amessage3temp = stringsetloc("...")
            amessage4temp = stringsetloc(" ")
			amessage5temp = stringsetloc("(Kris i'm worried about you)")
            global.weaponattemp = 14
            global.weapondftemp = 0
            global.weaponmagtemp = 12
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_ring
            global.weaponabilityicontemp = spr_symbol_mini_ring
             global.weaponabilitytemp = stringsetloc("Trance")
            global.value = 0
            break
        case "BounceBlade":
            weaponnametemp = stringsetloc("BounceBlade")
            global.weapondesctemp = stringsetloc("A pink saber with a rubber blade. Weak, but increases defence.")
            amessage2temp = stringsetloc("What is this, rubber?")
            amessage3temp = stringsetloc("Soft and squishy!")
            amessage4temp = stringsetloc("S-stop thwacking me!")
			amessage5temp = stringsetloc("Finally something safe.")
            global.weaponattemp = 2
            global.weapondftemp = 1
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Defense")
            global.value = 250
            break
        case "CheerScarf":
            weaponnametemp = stringsetloc("CheerScarf")
            global.weapondesctemp = stringsetloc("A scarf with colorful you-can-do-it imagery. Gains more TP from criticals.")
            amessage2temp = stringsetloc("Smiley faces? Ecch.")
            amessage3temp = stringsetloc("You can do it!")
            amessage4temp = stringsetloc("Now THIS is a tacky scarf! Faha!")
			amessage5temp = stringsetloc("(I would make a joke but Kris already seems annoyed)")
            global.weaponattemp = 1
            global.weapondftemp = 0
            global.weaponmagtemp = 2
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_smiley
             global.weaponabilitytemp = stringsetloc("Smiley")
            global.value = 250
            break
        case "MechaSaber":
            weaponnametemp = stringsetloc("MechaSaber")
            global.weapondesctemp = stringsetloc("The blade extends when you press the hilt. CHA-CHK!")
            amessage2temp = stringsetloc("* chk chk chk chk* Nah.")
            amessage3temp = stringsetloc("You'd look cool holding it, Kris!")
            amessage4temp = stringsetloc("* chk* A-AHH! Scared myself...")
			amessage5temp = stringsetloc("Kris, do you have to tell me something?")
            global.weaponattemp = 4
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_evil
             global.weaponabilitytemp = stringsetloc("Annoying")
            global.value = 250
            break
        case "AutoAxe":
            weaponnametemp = stringsetloc("AutoAxe")
            global.weapondesctemp = stringsetloc("Make sure to charge it by plugging it into the wall.")
            amessage2temp = stringsetloc("* chainsaw noises* Hahaha!!")
            amessage3temp = stringsetloc("(Is this a good idea?)")
            amessage4temp = stringsetloc("* zrrt* A-AHH! Scared myself...")
			amessage5temp = stringsetloc("This isn't a good thing")
            global.weaponattemp = 4
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = true
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_axe
            global.weaponabilityicontemp = spr_symbol_mini_evil
             global.weaponabilitytemp = stringsetloc("BadIdea")
            global.value = 250
            break
        case "FiberScarf":
            weaponnametemp = stringsetloc("FiberScarf")
            global.weapondesctemp = stringsetloc("A scarf made of soft microfiber. Balances attack and magic.")
            amessage2temp = stringsetloc("(Soft...)")
            amessage3temp = stringsetloc("Oh! My fur's staticy!")
            amessage4temp = stringsetloc("Sure, I'll... huh? It's a weapon?")
			amessage5temp = stringsetloc("What do you mean you use it to attack?")
            global.weaponattemp = 2
            global.weapondftemp = 0
            global.weaponmagtemp = 2
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 250
            break
        case "Ragger2":
            weaponnametemp = stringsetloc("Ragger2")
            global.weapondesctemp = stringsetloc("A sharp and scratchy scarf. Worse healing, better attack.")
            amessage2temp = stringsetloc("This is Ralsei's deal.")
            amessage3temp = stringsetloc("I'm a prickly prince!")
            amessage4temp = stringsetloc("(It's like Santa's beard?)")
			amessage5temp = stringsetloc("(This feels something sans would sell.")
            global.weaponattemp = 5
            global.weapondftemp = 0
            global.weaponmagtemp = -1
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_buff
             global.weaponabilitytemp = stringsetloc("Prickly")
            global.value = 250
            break
        case "BrokenSwd":
            weaponnametemp = stringsetloc("BrokenSwd")
            global.weapondesctemp = stringsetloc("A rejected sword cut into 2 pieces. Not even you can equip this...")
            amessage2temp = stringsetloc("... this is trash.")
            amessage3temp = stringsetloc("Should we fix this...?")
            amessage4temp = stringsetloc("(Wh... why give this to me?)")
			amessage5temp = stringsetloc("Don't worry honey, we will fix it together.")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_sword
            global.weaponabilityicontemp = spr_symbol_mini_down
             global.weaponabilitytemp = stringsetloc("Failure")
            global.value = 2
            break
        case "PuppetScarf":
            weaponnametemp = stringsetloc("PuppetScarf")
            global.weapondesctemp = stringsetloc("A scarf made of strange strings. For those that abandon healing.")
            amessage2temp = stringsetloc("No way, that's creepy.")
            amessage3temp = stringsetloc("If I have to fight...")
            amessage4temp = stringsetloc("(Feels like guitar strings...)")
			amessage5temp = stringsetloc("Kris, you can cut yourself!")
            global.weaponattemp = 10
            global.weapondftemp = 0
            global.weaponmagtemp = -6
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = true
            weaponchar4temp = false
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_scarf
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 0
            break
        case "FreezeRing":
            weaponnametemp = stringsetloc("FreezeRing")
            global.weapondesctemp = stringsetloc("A ring with a snowglobe on it. ... is that someone inside?")
            amessage2temp = stringsetloc("Heh, you steal this? Heh.")
            amessage3temp = stringsetloc("It's beautiful...")
            amessage4temp = stringsetloc("...")
			amessage5temp = stringsetloc("(Why can't i stop starring into it)?")
            global.weaponattemp = 4
            global.weapondftemp = 0
            global.weaponmagtemp = 4
            weaponboltstemp = 1
            weaponstyletemp = "?"
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = true
			weaponchar5temp = false
            global.weaponicontemp = spr_symbol_mini_ring
            global.weaponabilityicontemp = spr_symbol_mini_empty
             global.weaponabilitytemp = " "
            global.value = 1000
            break
			case "Coverbook":
            weaponnametemp = stringsetloc("Coverbook")
            global.weapondesctemp = stringsetloc("A book with some spells")
            amessage2temp = stringsetloc("boring")
            amessage3temp = stringsetloc("I can read this to you if you want Kris.")
            amessage4temp = stringsetloc("Is this Toriel's?")
			amessage5temp = stringsetloc("Thank you for giving it back")
            global.weaponattemp = 0
            global.weapondftemp = 0
            global.weaponmagtemp = 0
            weaponboltstemp = 0
            weaponstyletemp = " "
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = false
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = true
             global.weaponabilitytemp = " "
            global.weaponabilityicontemp = spr_symbol_mini_empty
            global.weaponicontemp = spr_symbol_mini_book
            global.value = 0
            break
			case "Little sword":
            weaponnametemp = stringsetloc("Little sword")
            global.weapondesctemp = stringsetloc("An old sword consumed by time")
            amessage2temp = stringsetloc("It's smaller than the last")
            amessage3temp = stringsetloc("Kris, you don't have to give it if you don't want to")
            amessage4temp = stringsetloc("Hey, stop it! Fahaha")
			amessage5temp = stringsetloc("It's quite sharp")
            global.weaponattemp = 6
            global.weapondftemp = -1
            global.weaponmagtemp = 0
            weaponboltstemp = 0
            weaponstyletemp = " "
            weapongrazeamttemp = 0
            weapongrazesizetemp = 0
            weaponchar1temp = true
            weaponchar2temp = false
            weaponchar3temp = false
            weaponchar4temp = false
			weaponchar5temp = false
             global.weaponabilitytemp = " "
            global.weaponabilityicontemp = spr_symbol_mini_empty
            global.weaponicontemp = spr_symbol_mini_sword
            global.value = 0
            break
			case "Kris's hand":
            weaponnametemp = stringsetloc("Kris's hand") //the name of the weapon
            global.weapondesctemp = stringsetloc("It's kris's hand?") //The description
            amessage2temp = stringsetloc("Why do you have 3 hands?") //Susie reaction to equipping
            amessage3temp = stringsetloc("KRIS?!") //Ralsei reaction
            amessage4temp = stringsetloc("Hey, stop it! Fahaha") //Noelle's reaction (she isn't in the game, i'll  save this for the tutorial of creating party members.
			amessage5temp = stringsetloc("WHAT?! Kris, honey, are you hurt?!") //Toriel reaction
            global.weaponattemp = 1 //The extra attack it gives
            global.weapondftemp = -1 //The extra defense 
            global.weaponmagtemp = 0 //The extra magic
            weaponboltstemp = 0  //This two i have no IDEA what i want to do, because they aren't used nor in deltarune nor here yet, maybe for the duration of the turn with the wristwatch
            weaponstyletemp = " "
            weapongrazeamttemp = 0 //This is the time you can graze a bullet before it gives less TP
            weapongrazesizetemp = 0 //This is the size of the graze area, it makes it bigger or smaller depending on what you put it (it multiplies the graze area with this)
            weaponchar1temp = true //If kris can equip
            weaponchar2temp = false //if susie can equip
            weaponchar3temp = false //If ralsei can equip
            weaponchar4temp = false //if noelle can equip
			weaponchar5temp = false //If toriel can equip
            global.weaponabilitytemp = "Creepyness"//The name of the ability, if it gives you one
            global.weaponabilityicontemp = spr_symbol_mini_evil //The symbol of the weapon ability, so the little simbol near the ability
            global.weaponicontemp = spr_symbol_mini_sword //The icon next to the weapon name, Sword for kris, Axe for susie, scarf for ralsei, ring for noelle...
            global.value = 0 //The global.value for selling it to shops
            break
    }
	
	
	global.weapon_characters = [
    weaponchar1temp,
    weaponchar2temp,
    weaponchar3temp,
    weaponchar5temp
];

}

