// Chapter 2 - The First Team, part A: episodes 2.1-2.4 and the Thursday evening.
// Track framing: lead_role() - you lead Live Events; deputy_role() - Dana leads, you are her deputy;
// eng_role() - you are a data engineer on the platform team under Ollie.

=== chapter2 ===
~ chapter = 2
# title: Chapter 2 - The First Team
Marta made everyone with a new role take a week off before starting it. You slept, walked, and mostly did not open Slack.
~ energy = MAX(energy, 75)
~ recover(15)
-> ep_2_1

= ep_2_1
~ episode = "2.1"
{
- eng_role():
    # bg: liveops
    November. The platform team is five desks, one rack of test consoles and Ollie, who is now officially the tech lead and still answers every question with "it depends".
    # show: ollie pleased right
    Welcome to the basement of the game. Everything players see stands on something we built and nobody documented. # speaker: Ollie
    Your first gift: the events data pipeline. The engineer who built it moved to the Warsaw office in September. He left no notes and a cron job called "do_not_touch". # speaker: Ollie
    In three weeks Live Events runs the Lantern Regatta, the first big event since the reorg. Every lantern a player earns goes through your pipeline. # speaker: Ollie
- lead_role():
    # bg: openspace_day
    November. Live Events is four desks by the window, a shared calendar and your name on a door that doesn't exist.
    # show: marta neutral right
    Your team: Dana, Sam from QA, and Kostya, a contractor who designs events and builds the tools for them. # speaker: Marta
    Your first event is the Lantern Regatta. Three weeks. The person who used to run events moved to the Warsaw office and left a spreadsheet called "events_FINAL_2". # speaker: Marta
    That's all the handover there is. # speaker: Marta
- else:
    # bg: openspace_day
    November. Live Events is four desks by the window, a shared calendar, and Dana's name on a door that doesn't exist.
    # show: dana neutral right
    Your team, deputy: me, you, Sam from QA, and Kostya, a contractor who designs events and builds the tools for them. # speaker: Dana
    First event is the Lantern Regatta, in three weeks. The person who used to run events moved to the Warsaw office and left a spreadsheet called "events_FINAL_2". # speaker: Dana
    I'll handle Marta and Viktor. You make sure the event actually works. # speaker: Dana
}
# hide: all
{met_sam:
    Sam waves from the next desk, still in the mustard sweatshirt. He has a new badge and an old fear in his eyes.
- else:
    At the next desk sits Sam Okoro, a junior tester just moved over from QA, in a mustard sweatshirt. He says hello like he's apologising for something.
}
# show: kostya pleased center
Kostya Bondar arrives at eleven with a beanie, a laptop covered in festival stickers and a coffee for everyone.
The reward tool is ninety percent done. The last ten percent is the fun part. # speaker: Kostya
Three weeks. No handover. Where do you start?
* [Spend two days talking to everyone who touched events before. Plan after. #cost: energy 10 #icon: social]
    ~ last_pick = "listen"
    ~ k_ch2_start = "listen"
    ~ spend_energy(10)
    You book half-hour talks with everyone: Sam, Kostya, two community managers, the support lead, and a video call with Warsaw.
    Sam tells you the event build crashes on one console model. Nobody wrote it down because "it's always been like that".
    Kostya, after the second coffee, admits the "ninety percent" is the screens. The reward logic is a copy of last year's, with last year's bugs.
    ~ knows_reward_risk = true
    ~ rep("team", 5)
    ~ gain("empathy", 1)
    ~ rel("sam", 1)
* [Write the full Regatta plan tonight and send it to everyone by morning. #cost: energy 20 #icon: work]
    ~ last_pick = "plan"
    ~ k_ch2_start = "plan"
    ~ spend_energy(20)
    ~ strain(3)
    By 2 a.m. the plan has milestones, owners, risks and a Gantt chart that would make Viktor cry with joy.
    In the morning everyone replies "looks good". Nobody adds anything. Kostya's line says "reward tool - done by day 10". He doesn't argue.
    ~ gain("organisation", 1)
    ~ rep("leadership_rep", 3)
    ~ rep("team", -2)
* [Ask the person who moved to Warsaw for one hour on a call. #icon: work]
    ~ last_pick = "dig"
    ~ k_ch2_start = "dig"
    He sounds relieved that someone finally asked.
    "The reward table double-pays on the last day of every event. We fixed it by hand every time, at midnight. It's not in any document, because I was the document."
    ~ knows_reward_risk = true
    ~ gain("communication", 1)
    ~ gain("technical", 1)
-
# show: lev neutral center
{
- last_pick == "listen":
    Two days of listening and you found two problems nobody had written down. That's the handover. It was in people's heads, not in the spreadsheet. # speaker: Lev #lev
- last_pick == "plan":
    A beautiful plan that nobody argued with. When nobody argues in week one, it's not agreement - it's distance. # speaker: Lev #lev
    Kostya wrote "done by day 10" because you asked him to fill in a cell. Ask him what he thinks, not where he fits. # speaker: Lev #lev
- else:
    One call, and you found the midnight fix that lived in one man's head. Every inherited system has one. Your job is to find it before it finds you. # speaker: Lev #lev
}
~ end_episode()
-> ep_2_2

= ep_2_2
~ episode = "2.2"
{
- eng_role():
    # bg: liveops
    # show: ollie pleased right
    Thursday, 18:50. Ollie rolls his chair to your desk with the grin he uses before asking for something.
    I changed how the pipeline counts lanterns. It's faster. Approve the merge, it's one click. Code review is for strangers - we're friends, right? # speaker: Ollie
    {rel_ollie < 0: After the weekend you refused him, the "we're friends" sounds like a test.}
- lead_role():
    # bg: marta_office
    # show: dana neutral right
    Dana catches you in the glass box Marta lent you for one-to-ones.
    I want to own the Regatta results. Run the numbers, present them to Viktor. I'm the best analyst on this team and you know it. # speaker: Dana
    {k_dana_promotion_fair: You were fair with me in that meeting. I'm asking you to be fair now. We're friends, right?|We're friends, right? Whatever happened with the promotion.} # speaker: Dana
    Sam was going to take the results. It's his chance to grow, and you told him so on Monday.
- else:
    # bg: marta_office
    # show: dana worried right
    Dana closes the door of the glass box behind her.
    Marta wants the Regatta plan signed off tomorrow. The reward part isn't ready. Tell her it is - I'll finish it over the weekend. # speaker: Dana
    You and me against the calendar. We're friends, right? # speaker: Dana
}
* [Same rules as for anyone else, and say so kindly. #icon: work]
    ~ last_pick = "same_rules"
    ~ k_friend_rules = "same"
    {
    - eng_role():
        I'll review it properly. Tonight, if that helps. Friends review each other's code more carefully, not less. # speaker: You
        # show: ollie angry right
        Ollie groans, rolls away, and an hour later comes back. Your review found that the faster count drops lanterns earned in the last second of a race.
        # show: ollie pleased right
        Fine. You were right. Don't let it go to your head. # speaker: Ollie
        ~ gain("technical", 1)
        ~ rel("ollie", 1)
        ~ spend_energy(5)
    - lead_role():
        The results stay with Sam, with you checking his work. That's the deal I made on Monday, and I'm not changing it because we're friends. # speaker: You
        # show: dana angry right
        Dana's jaw sets. Then, after a long second, she nods.
        Fine. But when he gets stuck, he comes to me, not to you. # speaker: Dana
        ~ rel("dana", -1)
        ~ rel("sam", 1)
        ~ rep("team", 3)
    - else:
        I won't tell Marta it's ready. I'll help you finish it - and I'll tell her what's left, with a date. # speaker: You
        # show: dana worried right
        Dana stares at you. Then she sits down and opens the file.
        Two days. Not the weekend. Then I'm telling her myself. # speaker: Dana
        ~ rel("dana", 1)
        ~ gain("organisation", 1)
        ~ spend_energy(10)
    }
* [It's a small thing. Do the favour. #icon: social]
    ~ last_pick = "favour"
    ~ k_friend_rules = "favour"
    {
    - eng_role():
        You click approve. Ollie salutes you with his mug.
        Nobody notices that lanterns earned in the last second of a race disappear. Not yet.
        ~ rel("ollie", 1)
        ~ reward_bug = true
    - lead_role():
        You give Dana the results. Sam reads the message twice and says "of course, it makes sense". It doesn't sound like it makes sense to him.
        ~ rel("dana", 1)
        ~ rel("sam", -2)
        ~ rep("team", -3)
    - else:
        You tell Marta the plan is ready. Dana works through the weekend. On Monday the reward logic is still a copy of last year's.
        ~ rel("dana", 1)
        ~ rep("leadership_rep", -2)
        ~ reward_bug = true
    }
* [Ask what is really going on before you answer. #icon: social]
    ~ last_pick = "talk"
    ~ k_friend_rules = "talk"
    {
    - eng_role():
        Why the rush? It's Thursday evening and the Regatta is in two weeks. # speaker: You
        # show: ollie worried right
        Because Viktor asked me in front of everyone why the pipeline is slow, and I want to show him it isn't. # speaker: Ollie
        So it's about Viktor, not the code. You review it together for half an hour and find the dropped lanterns. Ollie takes the faster version to Viktor anyway - the fixed one.
        ~ rel("ollie", 1)
        ~ gain("empathy", 1)
    - lead_role():
        Why the results, Dana? Not the event design, not the tools - the results. # speaker: You
        # show: dana worried right
        Because results get shown to Viktor. Design gets shown to nobody. I lost the lead role. I need him to see me. # speaker: Dana
        You give Sam the results and Dana the Regatta review with Viktor - she presents, Sam's analysis goes on her slides with his name on it. Both say yes.
        ~ rel("dana", 1)
        ~ rel("sam", 1)
        ~ gain("empathy", 1)
    - else:
        Why can't Marta know? She knows plans slip. # speaker: You
        # show: dana worried right
        Because I'm new in this role and the first thing I'd tell her is that I'm late. # speaker: Dana
        Then tell her first, and tell her with a plan. That's not late. That's leading. # speaker: You
        Dana tells Marta herself the next morning. Marta says "thanks for telling me early" and moves the sign-off to Wednesday.
        ~ rel("dana", 2)
        ~ gain("communication", 1)
    }
-
# hide: all
# show: lev neutral center
{
- last_pick == "same_rules":
    Friendship survived the rules. It usually does. What it doesn't survive is finding out later that the rules bent for someone else. # speaker: Lev #lev
- last_pick == "favour":
    A favour to a friend is free on the day you do it. You pay for it later, and usually someone else pays first. # speaker: Lev #lev
- else:
    "We're friends, right?" is never really a question about friendship. You asked what it was about, and the answer was fear. That one you can work with. # speaker: Lev #lev
}
~ end_episode()
-> ep_2_3

= ep_2_3
~ episode = "2.3"
# bg: openspace_day
# show: sam worried center pose=asleep
Tuesday, 10:40. Sam is asleep at his desk, head on his folded arms, his screen showing an AI chat window with a test report half generated.
Dana walks past, sees him, looks at you, and keeps walking.
You know from the logs that his builds ran until 4 a.m. three nights in a row.
* [Wake him gently, take him for a coffee and ask what's going on. #cost: energy 5 #icon: social]
    ~ last_pick = "talk"
    ~ k_sam_asleep = "talked"
    ~ spend_energy(5)
    # bg: studio_kitchen
    # show: sam worried center
    Over coffee it comes out in pieces. He's been rerunning the console crash every night because he can't find the cause, and he doesn't want anyone to know he can't.
    The AI tool writes my reports. I read them in the morning so I can explain them. Mostly. # speaker: Sam
    You agree on two things: he asks for help after one day stuck, not after five, and he never sends a report he can't explain.
    # show: sam pleased center
    ~ rel("sam", 2)
    ~ gain("empathy", 1)
    ~ rep("team", 2)
* [Let him sleep, and mention it to Marta so it's on record. #icon: work]
    ~ last_pick = "report"
    ~ k_sam_asleep = "reported"
    Marta listens, thanks you, and talks to Sam that afternoon. He comes back red-faced and works with his headphones on for the rest of the week.
    He doesn't ask you for help again.
    ~ rel("sam", -2)
    ~ rep("leadership_rep", 2)
    ~ gain("organisation", 1)
* [Pretend you didn't see. Everyone has bad nights. #icon: rest]
    ~ last_pick = "ignore"
    ~ k_sam_asleep = "ignored"
    You go back to your screen. At noon Sam wakes up, sends the AI report without reading it, and goes for lunch.
    The report says the console crash is "fixed". It isn't.
    ~ reward_bug = true
-
# hide: all
# show: lev neutral center
{
- last_pick == "talk":
    People hide problems when they think the problem is them. You showed him the problem was the crash. Now he'll bring you the next one early. # speaker: Lev #lev
- last_pick == "report":
    You protected the process and lost the person. Sometimes that's the right trade. Here you skipped the cheap step: asking him first. # speaker: Lev #lev
- else:
    You were kind to his sleep and unkind to his work. The report he didn't read will come back with your name on it. # speaker: Lev #lev
}
~ end_episode()
-> evening_2a

= evening_2a
# bg: openspace_night
# hide: all
# evening
Thursday. The Regatta build is locked for testing. For one evening there is nothing you can fix.
{
- romance_enabled && rom_dana >= 1:
    Dana: "Dinner? I know a place with bad wine and good soup. 8pm."
- romance_enabled && rom_ollie >= 1:
    Ollie: "Pub. 8. You pick the music, I pick the table."
- romance_enabled && rom_teo >= 1:
    Teo: "Gallery opening on Podil, free wine, terrible art. You in? 8pm."
- else:
    The team chat: "Pub tonight! Kostya is buying the first round, allegedly."
}
* {romance_enabled && rom_dana >= 1} [Dinner with Dana. #icon: romance #cost: energy 5]
    -> date_dana
* {romance_enabled && rom_ollie >= 1} [The pub with Ollie. #icon: romance #cost: energy 5]
    -> date_ollie
* {romance_enabled && rom_teo >= 1} [The gallery with Teo. #icon: romance #cost: energy 5]
    -> date_teo
* [The pub with the team. #icon: social #cost: energy 10]
    -> team_pub
* [Read the console certification guide you keep putting off. #icon: study #cost: energy 10]
    ~ spend_energy(10)
    ~ strain(2)
    ~ gain("technical", 1)
    # bg: home_blackout
    The outage starts at nine. You finish the chapter on certification by lantern light and learn why a "small" console fix takes four extra days.
    ~ studied_cert = true
    -> ep_2_4
* [Go home and do nothing. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # bg: home_blackout
    You make soup, call your mother, and sleep nine hours.
    -> ep_2_4

= date_dana
~ spend_energy(5)
# bg: bistro_evening
# show: dana pleased center outfit=evening pose=romance
The soup is good, the wine is as bad as promised, and Dana talks about work for exactly ten minutes before she stops herself.
Rule: no Regatta after the soup. # speaker: Dana
You learn she wanted to be an architect, that she hates her own laugh, and that she laughs a lot when she forgets to hate it.
At her door she kisses you, then holds the door open.
One drink. I have a meeting at nine and so do you. # speaker: Dana
You both miss the start of the meeting by four minutes.
~ rom_dana = MIN(rom_dana + 1, 3)
~ rel("dana", 1)
~ motivate(10)
-> ep_2_4

= date_ollie
~ spend_energy(5)
# bg: cafe_lev_night
# show: ollie pleased center outfit=evening pose=romance
The pub is Lev's café after hours, because Ollie says pubs are too loud and Lev doesn't mind.
Ollie picks the corner table and you pick the music. He pretends to hate your music for two songs and then hums along.
I'm bad at this part. Talking without a terminal open. # speaker: Ollie
You're doing fine. # speaker: You
He walks you home. At the door he asks if the tea is any good. It isn't, so you open the wine instead, and the evening ends there for everyone but you two.
~ rom_ollie = MIN(rom_ollie + 1, 3)
~ rel("ollie", 1)
~ motivate(10)
-> ep_2_4

= date_teo
~ spend_energy(5)
# bg: rooftop_night
# show: teo pleased center outfit=evening pose=romance
The art is truly terrible. Teo gives a whispered marketing pitch for each piece until the artist starts to look worried.
You end up on the gallery's roof with two plastic cups of wine and the whole of Podil below you.
I spend all day making people excited about things. You're the first person in a long time who makes me want to shut up and listen. # speaker: Teo
He walks you to your door. You invite him in for a last glass, and the night closes behind the door.
~ rom_teo = MIN(rom_teo + 1, 3)
~ rel("teo", 1)
~ motivate(10)
-> ep_2_4

= team_pub
~ spend_energy(10)
~ motivate(5)
# bg: bistro_evening
Kostya does buy the first round, then discovers his card is at home. Sam laughs so hard he has to put his glass down.
Late in the evening the table thins out, and you end up talking to one person for an hour.
* {romance_enabled && rom_dana == 0} [Dana, who stays when everyone else leaves. #romance]
    # show: dana pleased center outfit=evening pose=romance
    She tells you about the architect she didn't become. You tell her about the analyst you didn't plan to be. When you both stand up, she takes your hand and doesn't let go until the taxi.
    ~ rom_dana = 1
    ~ rel("dana", 1)
* {romance_enabled && rom_ollie == 0} [Ollie, who is explaining netcode on a napkin. #romance]
    # show: ollie pleased center outfit=evening pose=romance
    By the third napkin you understand netcode and he understands that you were listening. He walks you to the metro and kisses you on the cheek, very fast, like a bug he wants to fix before anyone sees.
    ~ rom_ollie = 1
    ~ rel("ollie", 1)
* {romance_enabled && rom_teo == 0} [Teo, who arrived late with flowers for the bartender. #romance]
    # show: teo pleased center outfit=evening pose=romance
    The flowers were for the bartender's birthday, he says. The way he looks at you says the next ones won't be.
    ~ rom_teo = 1
    ~ rel("teo", 1)
* [Sam, who finally stops apologising.]
    # show: sam pleased center
    Sam tells you about his parents, who think he "fixes computers", and about the bug he found last year that nobody believed. You promise to believe the next one.
    ~ rel("sam", 2)
-
-> ep_2_4

= ep_2_4
~ episode = "2.4"
# bg: warroom
# hide: all
Thursday of the next week, 19:20. The Regatta patch goes out tomorrow. It also carries the anti-cheat fixes everyone has been waiting for since summer.
# show: sam worried left
Sam found a bug an hour ago. On consoles, the new lantern reward screen shows the wrong number of lanterns for players who sailed with a full crew. The real rewards are correct. Only the screen lies. # speaker: Sam
About four percent of players. The fix is two days of work, plus console certification on top. # speaker: Sam
{studied_cert: You know from your evening reading that "plus certification" means four days, not one.}
{knows_reward_risk: And you know the old reward table double-pays on the last day. One more thing to watch.}
# show: teo worried right
Teo has paid three streamers to show off the new reward screen on Monday. The posts are already scheduled.
{
- eng_role():
    # show: ollie neutral center
    The new screen sits behind a feature flag. It's your pipeline and your data under it. What do we ship? # speaker: Ollie
- lead_role():
    # show: marta neutral center
    The new screen sits behind a feature flag. It's your event. What do we ship tomorrow? # speaker: Marta
- else:
    # show: dana worried center
    The new screen sits behind a feature flag. Marta asked me, and I'm asking you. What do we ship tomorrow? # speaker: Dana
}
* [Ship the patch with the anti-cheat fixes, keep the new screen flagged off, move the streamers. #icon: work]
    ~ last_pick = "split"
    ~ k_patch = "split"
    The anti-cheat fixes go out on Friday. The new screen stays dark until the fix passes certification.
    # show: teo angry right
    The streamer posts are scheduled! They paid for Monday! # speaker: Teo
    You offer the streamers something better: early access to the final Regatta race map on Monday, and the reward screen in a second video next week. Two of three say yes. The third keeps the money and posts anyway.
    ~ rep("players", 5)
    ~ rep("publisher", 2)
    ~ rel("teo", -1)
    ~ gain("business", 1)
* [Delay the whole patch until the fix is in. Nothing goes out with a known bug. #icon: work]
    ~ last_pick = "delay"
    ~ k_patch = "delay"
    The patch slips a week. On Saturday cheaters flood the old Regatta leaderboard, and the anti-cheat fixes sit in a branch nobody can ship.
    # show: ollie angry center
    We held back anti-cheat because of a screen that has an off switch. # speaker: Ollie
    ~ rep("players", -5)
    ~ rep("team", -2)
    ~ gain("organisation", 1)
* [Ship everything as is. The real rewards are right - add a known-issue line to the notes. #icon: work]
    ~ last_pick = "ship"
    ~ k_patch = "ship"
    ~ bug_shipped = true
    It ships. On Saturday a player posts two screenshots side by side: "the game is stealing lanterns". It has eight thousand upvotes by Sunday.
    Players plan their crews by the numbers on screen. Wrong numbers mean wrong choices, and "it's only the display" calms nobody.
    ~ rep("players", -8)
    ~ rel("teo", 1)
* [Ship everything, then fix it over the weekend for a Monday hotfix. #cost: energy 30 #icon: work]
    ~ last_pick = "weekend"
    ~ k_patch = "weekend"
    ~ bug_shipped = true
    ~ spend_energy(30)
    ~ strain(10)
    You, Ollie and Sam spend Saturday and Sunday on it. The hotfix is ready on Sunday night and passes certification on Thursday.
    For six days players see the wrong numbers anyway, and the angry thread finds you on Saturday morning.
    ~ rep("players", -4)
    ~ rel("ollie", 1)
    ~ rel("sam", 1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "split":
    You separated what was urgent from what was broken, with the switch that exists for exactly that. A moved date can be moved back. Players' trust can't. # speaker: Lev #lev
- last_pick == "delay":
    Careful is good. But you held back the fix for cheaters because of a display bug in a feature you could switch off. Ask what each part of a release protects. # speaker: Lev #lev
- last_pick == "ship":
    "It's only the display" is true for engineers. For players the screen is the game. # speaker: Lev #lev
- else:
    Heroic weekend, and players still saw the wrong numbers for six days. Heroics are what we do when we didn't use the simpler switch. # speaker: Lev #lev
}
~ end_episode()
-> chapter2b

// ------------------------------------------------------------------
// Track helpers for Chapter 2 and later.
// ------------------------------------------------------------------
=== function eng_role() ===
~ return track == "engineering"

=== function lead_role() ===
~ return track != "engineering" and k_lead_live_events == "you"

=== function deputy_role() ===
~ return track != "engineering" and k_lead_live_events != "you"
