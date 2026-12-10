// Chapter 3 - The Milestone, part A: episodes 3.1-3.4 and the Friday evening.
// Track framing as in Chapter 2: lead_role(), deputy_role(), eng_role().

=== chapter3 ===
~ chapter = 3
# title: Chapter 3 - The Milestone
January. The studio comes back from the holidays to a new season plan pinned on every wall: Driftline Season 3, "Deep Water", launches in March.
Every Halvard milestone pays for two months of salaries. Miss one, and the money stops.
~ energy = MAX(energy, 70)
~ recover(10)
-> ep_3_1

// ------------------------------------------------------------------
// 3.1 "Milestone not accepted" - the publisher moves the goalposts
// ------------------------------------------------------------------
= ep_3_1
~ episode = "3.1"
# bg: publisher_office
# show: helen neutral center pose=video_call
Tuesday, 11:00. A video call with Halvard. Helen sits in a glass office in another city, a fountain pen next to her keyboard.
We can't accept milestone four. The build is fine. But the agreed scope included the crew retention feature, and I don't see it. # speaker: Helen
{
- eng_role():
    Ollie mutes the call and turns to you. "Crew retention was never in milestone four. It was in the wish list. You built the data for it - is it in the contract or not?"
- lead_role():
    Viktor is on the call, camera off. He writes to you in the chat: "Your team's milestone. Handle it."
- else:
    Dana is on the call, so is Viktor with his camera off. Dana writes to you in the chat: "You read the contract. I didn't. Help."
}
You did read it. The milestone definition is a one-page appendix. Crew retention is not on it. It was in an email from Helen in October, with the words "would be great".
{helen_burned: Helen still remembers the leaderboard story from your first month. She doesn't say it. She doesn't have to.}
{k_culprit == "kostya": Her last email from the Regatta still has Kostya's name in it.}
If the milestone isn't accepted this week, the payment slips to March. # speaker: Helen
* [Share the appendix on screen, calmly, and offer a dated plan for crew retention in the next milestone. #check: communication 5 #icon: work]
    ~ check_used = true
    ~ last_pick = "contract"
    {check_result:
        ~ k_milestone = "ms_contract"
        You share the page and read the milestone line out loud, no adjectives.
        This is what milestone four says. Crew retention is a good idea, and we'd like to build it properly - here is a date for it in milestone five. # speaker: You
        # show: helen pleased center pose=video_call
        Helen looks at the page for a long moment. Then she writes something with her fountain pen, on paper.
        Fair. I'll accept four today. Five gets crew retention, and I'll hold you to that date. # speaker: Helen
        ~ rep("publisher", 5)
        ~ rep("leadership_rep", 3)
        ~ rel("helen", 2)
        ~ gain("communication", 1)
    - else:
        ~ k_milestone = "ms_contract_failed"
        You share the page. Something in your voice says "gotcha", and Helen hears it.
        # show: helen angry center pose=video_call
        I know what the appendix says. I wrote it. I'm asking what you'll do for us, not what you can get away with. # speaker: Helen
        She accepts the milestone on Friday, with a two-page list of "concerns" attached and her VP in copy.
        ~ rep("publisher", -5)
        ~ rel("helen", -2)
        ~ strain(5)
    }
* [Agree to add crew retention now. Two extra weeks of work, the money matters more. #icon: work]
    ~ last_pick = "concede"
    ~ k_milestone = "ms_concede"
    # show: helen pleased center pose=video_call
    Thank you. That's the partnership I was hoping for. # speaker: Helen
    The team hears about it at stand-up. Two weeks of work appear in a schedule that had none to spare. Nobody says anything, which is how you know they will later.
    ~ rep("publisher", 5)
    ~ rep("team", -5)
    ~ spend_energy(10)
    ~ strain(5)
    ~ rel("helen", 1)
* [Say nothing on the call. Ask Viktor to take it up with Helen's VP. #icon: work]
    ~ last_pick = "escalate"
    ~ k_milestone = "ms_escalate"
    # hide: all
    # bg: viktor_office
    # show: viktor angry center
    You want me to go over her head on a contract question you could have answered in one sentence? # speaker: Viktor
    He does it anyway. The milestone is accepted on Thursday. Helen stops copying you on her emails.
    ~ rep("publisher", -3)
    ~ rel("helen", -2)
    ~ rel("viktor", -1)
    ~ gain("business", 1)
-
# hide: all
# show: lev neutral center
{
- k_milestone == "ms_contract":
    You used the paper without hitting her with it. A contract is the floor of a relationship, not the whole house. # speaker: Lev #lev
- k_milestone == "ms_contract_failed":
    You were right, and you made her lose. Publishers forgive being wrong. They don't forgive being cornered on a call with their boss listening. # speaker: Lev #lev
- k_milestone == "ms_concede":
    Two weeks of your team's time for one week of Helen's mood. The next "would be great" will arrive in exactly the same way. # speaker: Lev #lev
- else:
    Escalation is a tool, not a hiding place. You sent Viktor to fight a fight you were better armed for. # speaker: Lev #lev
}
~ end_episode()
-> ep_3_2

// ------------------------------------------------------------------
// 3.2 "Two weeks for the showcase" - prioritisation under hype
// ------------------------------------------------------------------
= ep_3_2
~ episode = "3.2"
# bg: warroom
# show: teo pleased right
A week later. Teo bursts into the war room with his laptop open like a tray.
Halvard got us a slot at their showcase stream. Two weeks from Friday. Twelve minutes, live, a hundred thousand viewers. # speaker: Teo
I promised them the diving mechanic. Players have wanted to dive since the flood. It'll be huge. # speaker: Teo
{k_milestone == "ms_concede": The diving mechanic is scheduled after crew retention - the feature you agreed to add last week.}
The diving mechanic exists as a prototype. It crashes about once every ten minutes, and the water shader only works on one graphics card.
{
- k_teo_numbers == "full" or k_teo_numbers == "rebuilt":
    Teo looks at you a moment longer than at the others. He remembers the anniversary slide. "You'll tell me if it's a bad idea. You always do."
- k_teo_numbers == "escalated":
    Teo doesn't look at you at all. He remembers who went to Marta about his refund chart.
- else:
    Teo smiles at you like an old accomplice. "We're good at making things look good, you and me."
}
{
- k_kostya == "goals" or k_kostya == "extend":
    Kostya is still on the team. He says the showcase build needs a "moment" and sketches one on a napkin: a whale under the boat.
- else:
    Without Kostya there is nobody on the team who designs moments. There's you, a prototype and twelve minutes.
}
* [Show what's real: a polished twelve minutes of Season 3 sailing, and diving as a short teaser at the end. #icon: work]
    ~ last_pick = "real"
    ~ k_showcase = "sc_real"
    # show: teo worried right
    A teaser? I promised them diving. # speaker: Teo
    You promised them a reason to watch. A ten-second dive that works is a reason. A ten-minute dive that crashes live is a clip people share for years. # speaker: You
    He sulks for an afternoon. Then he writes the teaser line himself: "And next season... down."
    ~ rep("players", 3)
    ~ rep("publisher", 2)
    ~ rel("teo", 1)
    ~ gain("business", 1)
* [Build a scripted demo: a recorded dive played live, so nothing can crash. #icon: work]
    ~ last_pick = "scripted"
    ~ k_showcase = "sc_scripted"
    # show: teo pleased right
    Nobody will know. Everyone does this. # speaker: Teo
    The stream goes perfectly. Two days later a dataminer finds that the diving code in the public build is a prototype, and a video called "Driftline faked its showcase" gets four hundred thousand views.
    ~ rep("players", -6)
    ~ rep("publisher", 3)
    ~ rel("teo", 1)
* [Give Teo the full diving demo. The team works the next two weeks in crunch to make it stable. #cost: energy 25 #icon: work]
    ~ last_pick = "crunch"
    ~ k_showcase = "sc_crunch"
    ~ spend_energy(25)
    ~ strain(10)
    Two weeks of late nights. The dive works on stream, the chat explodes, Teo hugs everyone, including people he has never met.
    The week after, half the team is sick, and Season 3 is a week behind.
    ~ rep("players", 5)
    ~ rep("team", -6)
    ~ rel("teo", 2)
    ~ gain("organisation", 1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "real":
    You turned a promise into a teaser. The best showcases show less than the trailer and work better than the rumour. # speaker: Lev #lev
- last_pick == "scripted":
    A fake demo is a loan from players' trust at a very bad interest rate. Somebody always opens the build. # speaker: Lev #lev
- else:
    It worked, and you paid for it with a week of the season and half your team's health. Ask yourself who promised the dive - and who paid. # speaker: Lev #lev
}
~ end_episode()
-> ep_3_3

// ------------------------------------------------------------------
// 3.3 "Dupe at launch" - incident
// ------------------------------------------------------------------
= ep_3_3
~ episode = "3.3"
# bg: server_room
Friday, launch day of the Season 3 preview weekend. 21:40.
# show: ollie worried center
Somebody found a dupe. If two players hand each other a salvage crate during the dive loading screen, both keep it. # speaker: Ollie
It's on a streamer's channel already. The rare pearl price on the player market has dropped forty percent in an hour. # speaker: Ollie
{k_showcase == "sc_crunch": Ollie looks like a man who slept six hours in the last three days. So do you.}
{
- eng_role():
    You're on call tonight. It's your data that shows who duped and when. Ollie can write the fix, but it's your call what we do with the economy. # speaker: Ollie
- lead_role():
    It's your event's weekend. Viktor wrote one word in the incident channel: "Options?" # speaker: Ollie
- else:
    Dana is on a plane back from Warsaw, phone off for two more hours. You're the one in charge of Live Events tonight. # speaker: Ollie
}
* [Close trading, roll the servers back to before the dupe, give everyone a compensation crate. #icon: work]
    ~ last_pick = "rollback"
    ~ k_dupe = "dupe_rollback"
    The rollback takes four hours. Every player loses the evening's progress, honest or not. The compensation crate softens it, a little.
    Players are angry, but they understand a rollback. The market recovers by Sunday.
    ~ rep("players", -2)
    ~ rep("leadership_rep", 3)
    ~ gain("organisation", 1)
    ~ spend_energy(10)
* [Hotfix tonight, find the dupers in the logs, ban the worst and remove the duped items. #cost: energy 20 #icon: work]
    ~ last_pick = "bans"
    ~ k_dupe = "dupe_bans"
    ~ spend_energy(20)
    ~ strain(5)
    You and Ollie work until four. The fix goes out at one. The logs show three hundred dupers. Twelve made more than a thousand crates; they're banned. The rest lose the duped items and get a warning.
    One of the twelve is the streamer who found it. His fans spend the weekend in your forums.
    ~ rep("players", 3)
    ~ rel("ollie", 1)
    ~ gain("technical", 1)
    ~ gain("analytics", 1)
* [Hotfix tonight and quietly delete the duped items. No bans, no announcement. #icon: work]
    ~ last_pick = "quiet"
    ~ k_dupe = "dupe_quiet"
    The fix goes out at midnight. By morning the duped items are gone, and nobody explains why.
    On Monday someone finds a pearl missing from an honest inventory - a bug in the deletion script - and the forum thread is titled "they're stealing from us again".
    ~ rep("players", -5)
    ~ rel("ollie", -1)
-
{last_pick != "rollback":
    # hide: all
    # bg: cert_lab
    # show: sam worried center
    Saturday, 09:10. The PC fix is live. The console version sits in the certification room, on a row of dev kits that run one test at a time.
    Platform holders check every build twice. The earliest they can pass it is Tuesday. Until then the dupe still works on consoles. # speaker: Sam
    {studied_cert: You know this queue from the evening with the certification guide. You asked for an expedited slot at midnight, so Tuesday is already the fast lane.}
    {
    - last_pick == "bans":
        You close crate trading on consoles only and post one honest line - PC fixed, consoles on Tuesday.
        ~ rep("players", 1)
    - else:
        You close crate trading on consoles only. Without an announcement, the forums decide it's another bug.
    }
}
# hide: all
# show: lev neutral center
{
- last_pick == "rollback":
    A rollback punishes everyone equally, which players strangely find fair. Clean, simple, expensive. Sometimes the blunt tool is the right one. # speaker: Lev #lev
- last_pick == "bans":
    You used data to tell the guilty from the unlucky. That's harder than a rollback and better for trust. Watch your hours, though - incidents end, tiredness doesn't. # speaker: Lev #lev
- else:
    Silence in an incident is never neutral. Players fill it with the worst story available. # speaker: Lev #lev
}
~ end_episode()
-> evening_3a

// ------------------------------------------------------------------
// Friday evening (the week after the preview weekend)
// ------------------------------------------------------------------
= evening_3a
# bg: openspace_night
# hide: all
# evening
Friday a week later. The preview weekend is behind you, the launch is five weeks ahead, and for once the incident channel is quiet.
{
- romance_enabled && rom_dana >= 1:
    Dana: "I owe you a dinner and an apology for my mood this week. Same place, 8pm?"
- romance_enabled && rom_ollie >= 1:
    Ollie: "I fixed the dupe and nobody thanked me. You can thank me with dumplings. 8pm."
- romance_enabled && rom_teo >= 1:
    Teo: "Jazz bar on Reitarska. They let me in because I once tweeted about them. 8pm?"
- else:
    The team chat: "Pub quiz rematch. Off By One is back."
}
* {romance_enabled && rom_dana >= 1} [Dinner with Dana. #icon: romance #cost: energy 5]
    -> date3_dana
* {romance_enabled && rom_ollie >= 1} [Dumplings with Ollie. #icon: romance #cost: energy 5]
    -> date3_ollie
* {romance_enabled && rom_teo >= 1} [Jazz with Teo. #icon: romance #cost: energy 5]
    -> date3_teo
* [Pub quiz with the team. #icon: social #cost: energy 10]
    -> quiz3
* [Read Halvard's contract appendices, all of them. #icon: study #cost: energy 10]
    ~ spend_energy(10)
    ~ strain(2)
    ~ gain("business", 1)
    # bg: home_blackout
    Forty pages. On page thirty-one you find the clause about what happens to milestone payments if the publisher cuts the budget. You read it twice.
    ~ read_contract = true
    -> ep_3_4
* [Go home, cook, sleep. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # bg: home_blackout
    You cook something that needs three hours and no screens. It's the best evening of the month.
    -> ep_3_4

= date3_dana
~ spend_energy(5)
# bg: bistro_evening
# show: dana pleased center outfit=evening pose=hands_on_hips
Dana arrives in a leather jacket you've never seen and stands at the table until you notice.
I bought it after the Regatta. A present for surviving. # speaker: Dana
The apology lasts one sentence. The dinner lasts three hours. You argue about the showcase, then about architecture, then about nothing at all.
~ rom_dana = MIN(rom_dana + 1, 3)
~ rel("dana", 1)
~ motivate(10)
-> ep_3_4

= date3_ollie
~ spend_energy(5)
# bg: pub_evening
# show: ollie pleased center outfit=evening pose=explaining
The dumpling place is tiny and loud. Ollie explains the dupe fix with dumplings as packets, and eats the evidence.
You know what's weird? I don't mind talking without a terminal anymore. Only with you, though. Don't tell anyone. # speaker: Ollie
~ rom_ollie = MIN(rom_ollie + 1, 3)
~ rel("ollie", 1)
~ motivate(10)
-> ep_3_4

= date3_teo
~ spend_energy(5)
# bg: pub_evening
# show: teo pleased center outfit=evening pose=pitching
The jazz bar is a basement with eight tables. Teo knows the bartender, the drummer and, somehow, the drummer's mother.
Between sets he stops talking for a whole song. Then he says that showcases are easy and quiet evenings are hard, and that he's practising.
~ rom_teo = MIN(rom_teo + 1, 3)
~ rel("teo", 1)
~ motivate(10)
-> ep_3_4

= quiz3
~ spend_energy(10)
~ motivate(5)
# bg: pub_evening
# show: sam pleased left outfit=evening pose=shy
Off By One loses by one point, which everyone agrees is the only acceptable result. Sam knows every answer about ships and none about music.
Later the table thins out, and you end up next to one person.
* {romance_enabled && rom_dana == 0} [Dana, who argued with the quizmaster and won. #romance]
    # show: dana pleased right outfit=evening pose=hands_on_hips
    She walks you to the metro and, at the last moment, kisses you as if she'd been planning it for a month. She probably had.
    ~ rom_dana = 1
    ~ rel("dana", 1)
* {romance_enabled && rom_ollie == 0} [Ollie, who knew every answer about ships and pretended not to. #romance]
    # show: ollie pleased right outfit=evening pose=explaining
    He admits he let Sam win the ship round. You admit you saw it. He goes red and asks if you'd like to see the river at night. You would.
    ~ rom_ollie = 1
    ~ rel("ollie", 1)
* {romance_enabled && rom_teo == 0} [Teo, who invented a team name for every other table. #romance]
    # show: teo pleased right outfit=evening pose=pitching
    He saves the best name for the two of you and doesn't say it out loud. He writes it on a napkin and puts it in your pocket.
    ~ rom_teo = 1
    ~ rel("teo", 1)
* [Sam, who wants to talk about work and then doesn't.]
    He tells you he's started reading the analytics books you mentioned in December. Slowly. With a dictionary.
    ~ rel("sam", 1)
    ~ gain("leadership", 1)
-
-> ep_3_4

// ------------------------------------------------------------------
// 3.4 "Weekend genius" - bonus vs rules
// ------------------------------------------------------------------
= ep_3_4
~ episode = "3.4"
# bg: platform_corner
# hide: all
# show: ollie pleased center
Monday. Ollie has the grin again.
I rewrote the netcode for dive sessions over the weekend. Latency down by a third. It's already live. # speaker: Ollie
Live? Without review? # speaker: You
It was Sunday. Nobody was here to review. And it works - look at the graph. # speaker: Ollie
The graph is beautiful. It is also the graph of a change that skipped review, certification checks and the release calendar, on a live game, three weeks after a dupe.
{
- eng_role():
    He's your lead, but Viktor asked you to sign the release log for platform this month. Your name is on the line he skipped.
- lead_role():
    He sits on platform, but your event runs on that netcode. Marta asks you whether Ollie deserves the spot bonus he's asked for.
- else:
    Dana forwards you Ollie's spot bonus request with one line: "You know him best. What do we say?"
}
{k_weekend_for_ollie: You remember the weekend you gave him in your first month. He does too.}
* [Give the bonus for the result, and in the same conversation, agree one rule: nothing goes live without a second pair of eyes. #icon: work]
    ~ last_pick = "bonus_rule"
    ~ k_ollie_bonus = "ob_bonus_rule"
    # show: ollie neutral center
    The bonus is for the graph. The rule is for the next Sunday, when the graph goes the other way. # speaker: You
    He argues for ten minutes, then signs the bonus form and the rule on the same page, because you put them on the same page.
    ~ rel("ollie", 1)
    ~ rep("team", 2)
    ~ gain("leadership", 1)
* [No bonus. Thank him in front of the team, and roll back to the reviewed version until the change goes through review. #icon: work]
    ~ last_pick = "rules"
    ~ k_ollie_bonus = "ob_rules"
    # show: ollie angry center
    You're rolling back a third of the latency because of a form. # speaker: Ollie
    The change passes review on Thursday with two small fixes, one of which would have crashed dives on one console. Ollie doesn't mention it. Neither do you.
    ~ rel("ollie", -1)
    ~ rep("leadership_rep", 3)
    ~ gain("organisation", 1)
* [Give the bonus and say nothing about the rules. Results are results. #icon: social]
    ~ last_pick = "quiet"
    ~ k_ollie_bonus = "ob_quiet"
    # show: ollie pleased center
    Ollie gets the bonus. Within a month two other engineers ship weekend changes straight to live, because that's apparently what gets rewarded.
    ~ rel("ollie", 2)
    ~ rep("team", -2)
    ~ cowboy_culture = true
-
# hide: all
# show: lev neutral center
{
- last_pick == "bonus_rule":
    You rewarded the result and fenced the method, in one conversation. People remember what got paid. Make sure they also remember why. # speaker: Lev #lev
- last_pick == "rules":
    You protected the process and the console that would have crashed. Ollie will sulk. Geniuses always do when the process catches them right. # speaker: Lev #lev
- else:
    Whatever you pay for, you get more of. You just paid for skipped reviews. # speaker: Lev #lev
}
~ end_episode()
-> chapter3b
