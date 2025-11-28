INCLUDE Moves.ink


// Starting Stats. Set at zero and modifiers will be added on with character creation and for story events. 
VAR strength = 0
VAR dexterity = 0
VAR constitution = 0
VAR intelligence = 0
VAR wisdom = 0
VAR charisma = 0

-> start_knot // this tells ink where to start the story

=== start_knot ===
You can be anyone you want to be! Everything from a humble farmboy to a legendary fighter is on the table. To make sure the party is balanced make sure you and your fellow players make characters that do different things. Certain spells or builds may be powerful, but nothing is effective against every enemy. There isn't one "best choice", so focus on what's most fun. 
To start making a character you have to make two choices. First is your race. 

***I liked the elfs from Lord of the Rings.  
-> elf_knot
***Can I be something cool? Like a dragon?
-> dragonborn_knot
***I'm happy as a human.
-> human_knot

=== elf_knot ===
elf
***Sound's good to me!
-> class_knot
***Let me pick something else. 
-> start_knot

=== dragonborn_knot ===
dragonborn
***Sound's good to me!
-> class_knot
***Let me pick something else. 
-> start_knot

=== human_knot ===
Humans live short, but bright lives. Their tenacity gives them some unique abilities. Humans get a boost to their ability scores, an extra feat, and more. 
***Sound's good to me!
-> class_knot
***Let me pick something else. 
-> start_knot

=== class_knot ===
The other big decision you have to make is your character's class. Think of your class like a job. There are dozens of classes, but below are some common ones that work in any campaign. 
What do you want to be good at?

***Fighting 
-> fighter_knot
***Magic
-> magic_knot
***Helping Others
-> support_knot

=== fighter_knot ===
Whack things with a big stick (or sword).
~ wisdom = wisdom - 1
-> tavernstart_knot 

=== magic_knot ===
Command time & space. 
~ wisdom = wisdom + 2
-> tavernstart_knot

=== support_knot ===
Cast restorative (or destructive) spells. 
~ wisdom = wisdom + 4
-> tavernstart_knot

=== tavernstart_knot ===
VAR memberOne = "Elf fighter Bob"
VAR memberTwo = "Human cleric Jill"
Your group has just returned from a long day. You sit down for reshrements with a {memberOne} at your right and a {memberTwo} at your left. 
As your party is relaxing you notice the innkeeper seems distraught. Over the course of ten minutes you see him spill multiple mugs as he stares off into space. 

Before you make your next choice consider that different characters will be suited to certain tasks. Characters who are wise can percieve things that others may not. To see if something is possible you perform a skill check. Your game master 
I stare at the bar tender.
{ wisdom > 12:
	<> "Me and my friends have dealt with a lot of unsavory characters. We could see what happened."
	-> wisSuccess
- else:
	<> "We could help you if you'd just let us!
	-> wisFail
}
=wisSuccess
You tell him that you will continue searching. He tells you they were last seen at the docks near a warehouse. 
-> docks_knot
=wisFail
He grumbles at you. But as he walks away you hear him mutter about idiots playing by the docks. You decide that you should investigate the port. 
-> docks_knot       

=== combatIntro_knot ===
Remember that treasure you were hunting for? You and your fellow adventurers have made it to the shack where it's supposed to be. But instead of being abaandoned a group of goblins have overrun it. They're not ready to give up their shinies and five of them surround you. 
{fighter_knot: -> fighterMoves}
{magic_knot: -> wizardMoves}
{support_knot: -> clericMoves}

=== puzzles_knot ===
You stand in front of two doors. 
Your GM has you check your passive perception to see what you notice. You don’t have to roll for this. You just add ten to your wisdom modifier. 

***What are passive checks?
-> passive_knot
***Let’s move on. 
-> moveOn_knot

=== passive_knot ===
A passive check is a special kind of ability check that doesn't involve any die rolls. Such a check can represent the average result for a task done repeatedly, such as searching for secret doors over and over again, or can be used when the DM wants to secretly determine whether the characters succeed at something without rolling dice, such as noticing a hidden monster.
->moveOn_knot

=== moveOn_knot ===
For [your character] your wisdom modifier is [wisdomMod], making your passive perception [10 + wisdomMod].

If passive perception is < 12
You see the three lamps to the left of the door. They are unlit.   

If passive perception is > 12

+ I think this is the solution.
    I was utterly astonished.
    "You are in jest!".
    -> resolution_knot
+ Let the rest of your party try and solve it.
    They got it wrong...
    -> resolution_knot
    
=== resolution_knot ===
This is the end of the demo!  


-> END // this marks the end of the story
         