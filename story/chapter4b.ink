// Chapter 4 - Head of Delivery, part B: episodes 4.5-4.9, the second evening, the chapter end.

=== chapter4b ===
-> ep_4_5

// ------------------------------------------------------------------
// 4.5 "Rina's pets" - killing a founder's feature
// ------------------------------------------------------------------
= ep_4_5
~ episode = "4.5"
# bg: allhands_hall
# show: rina pleased center outfit=evening pose=arms_open
August planning. Rina presents the autumn roadmap herself. Slide three is the Lighthouse: the in-game social hub she designed two years ago.
The Lighthouse is the soul of Driftline. This autumn we give it a whole team. Guilds, music, a radio station. # speaker: Rina
{eng_role(): Your team built the Lighthouse dashboard last year.|The Lighthouse team would be one of your four.} The numbers are not a secret, just unread: three percent of players open it in a month. It costs one team, full time, to keep it running.
{k_sam_memo == "memo_correct": Rina remembers the forty-one percent memo and the two weeks you asked for. She looks at you before she looks at anyone else.}
{k_cancel == "cx_both": Since the cancelled project in March, Rina knows you're the one who finds third options.}
* [Show Rina the numbers privately before the meeting ends, and propose a sunset with honour: the best parts move into the main game, the Lighthouse closes at Christmas. #check: empathy 5 #icon: social]
    ~ check_used = true
    ~ last_pick = "sunset"
    {check_result:
        ~ k_lighthouse = "lh_sunset"
        # bg: marta_office
        # show: rina worried center
        You don't open with three percent. You open with what players love in the Lighthouse - the radio, the guild board - and where they'd find it if it lived in the harbour instead.
        Rina is silent for a long time.
        I built it for players who never came. You want to give it to the ones who did. # speaker: Rina
        She announces the sunset herself, in her own words, at the next all-hands. The radio station moves to the harbour and becomes the most-used feature of the autumn.
        ~ rel("rina", 2)
        ~ rep("leadership_rep", 4)
        ~ rep("players", 2)
        ~ gain("empathy", 1)
    - else:
        ~ k_lighthouse = "lh_failed"
        # bg: marta_office
        # show: rina angry center
        You open with three percent. Rina hears "your idea failed" and nothing after it.
        Numbers can't measure a soul. Bring me something else. # speaker: Rina
        The Lighthouse gets its team. Rina stops inviting you to roadmap meetings.
        ~ rel("rina", -2)
        ~ rep("leadership_rep", -3)
    }
* [Keep the Lighthouse. It's the founder's company and her call. #icon: work]
    ~ last_pick = "keep"
    ~ k_lighthouse = "lh_keep"
    A whole team spends autumn on guilds and a radio station. By December the Lighthouse has four percent of players. Rina calls it "growth".
    ~ rel("rina", 1)
    ~ rep("team", -2)
    ~ rep("players", -1)
* [Ask Viktor to cut it in the budget review. Rina won't fight Viktor on money. #icon: work]
    ~ last_pick = "behind"
    ~ k_lighthouse = "lh_behind"
    Viktor cuts it in September, by email, with a table. Rina finds out from the table. She finds out who suggested it from Viktor, in the same email thread.
    ~ rel("rina", -3)
    ~ rel("viktor", 1)
    ~ rep("leadership_rep", -2)
-
# hide: all
# show: lev neutral center
{
- k_lighthouse == "lh_sunset":
    You let the founder bury her own idea, and gave her flowers for it. People can let go of anything if they keep their dignity. # speaker: Lev #lev
- k_lighthouse == "lh_failed":
    The right ending, told in the wrong order. With founders, start with what they loved, then show what it cost. # speaker: Lev #lev
- k_lighthouse == "lh_keep":
    Respect for the founder is not the same as obedience. Sometimes the most loyal thing is a difficult conversation. # speaker: Lev #lev
- else:
    You won without fighting, and she lost without a chance to fight. She'll remember that longer than the Lighthouse. # speaker: Lev #lev
}
~ end_episode()
-> ep_4_6

// ------------------------------------------------------------------
// 4.6 "A quarter for the netcode" - tech debt vs content
// ------------------------------------------------------------------
= ep_4_6
~ episode = "4.6"
# bg: warroom
# show: ollie neutral left
# show: teo pleased right
September planning for the autumn quarter. Two people want the same quarter.
Give me the whole quarter for the netcode. No events, no features. Every month we wait, the lag gets worse and the fixes get harder. # speaker: Ollie
And give me the Halloween event. It's our biggest month every year. Streamers are already asking. # speaker: Teo
{
- k_cancel == "cx_both":
    Half of the netcode rewrite survived the March cut. Ollie wants to finish the other half.
- k_cancel == "cx_own" && eng_role():
    The netcode rewrite was cancelled in March - your own recommendation. Ollie hasn't forgotten.
- else:
    The netcode has been waiting since winter. Every lag complaint on the forum has the same three words: "fix the boats".
}
{k_ollie_way == "ow_replace": Ollie speaks as principal engineer now. He has no team to protect, only the code.}
{rel_teo >= 3: Teo winks at you when Ollie isn't looking. He's sure you're on his side.}
* [Split the quarter: seventy percent netcode, a smaller Halloween event built on old tools. #icon: work]
    ~ last_pick = "split"
    ~ k_netcode = "nc_split"
    Both of them are disappointed in exactly the right amount. The netcode lands in December, a month late. Halloween is small and runs smoothly - the first event in a year with no lag complaints.
    ~ rel("ollie", 1)
    ~ rel("teo", 1)
    ~ rep("players", 3)
    ~ gain("organisation", 1)
* [Give Ollie the whole quarter. Halloween waits a year. #icon: work]
    ~ last_pick = "debt"
    ~ k_netcode = "nc_full"
    # show: teo angry right
    Teo has to call twelve streamers and tell them there's no Halloween. He makes you listen to the third call.
    In November the lag disappears. In December the player count drops anyway, because there was nothing new to come back for.
    ~ rel("ollie", 2)
    ~ rel("teo", -2)
    ~ rep("players", -2)
    ~ gain("technical", 1)
* [Halloween first. The netcode gets what's left. #icon: work]
    ~ last_pick = "content"
    ~ k_netcode = "nc_event"
    # show: ollie angry left
    The event is huge. On the third night the servers fall over under the load, for four hours, during the biggest stream.
    Ollie doesn't say "I told you so". He prints it out and pins it to the war room wall.
    ~ rel("teo", 2)
    ~ rel("ollie", -2)
    ~ rep("players", -3)
    ~ rep("leadership_rep", -2)
-
# hide: all
# show: lev neutral center
{
- last_pick == "split":
    Nobody got everything and the game got better. That's what planning looks like when it works - slightly disappointing for everyone. # speaker: Lev #lev
- last_pick == "debt":
    You paid the debt and forgot the players were waiting. Fixing the engine doesn't matter if nobody comes to drive. # speaker: Lev #lev
- else:
    Debt always collects. Usually on the worst night, on the biggest stage. # speaker: Lev #lev
}
~ end_episode()
-> autumn_walk

= autumn_walk
# hide: all
# bg: park_autumn
October. One Sunday the chestnuts on the hill above Podil turn yellow all at once, and you take the afternoon off for real.
{
- romance_enabled && rom_dana >= 2:
    # show: dana pleased center outfit=weekend pose=romance
    Dana walks fast, then slows down when she notices you're not keeping up. At the bench above the river she leans on your shoulder and says nothing for ten minutes, which for Dana is a speech.
- romance_enabled && rom_ollie >= 2:
    # show: ollie pleased center outfit=weekend pose=romance
    Ollie fills his pockets with chestnuts "for science" and explains how he'd simulate falling leaves. At the bench above the river he stops explaining and just holds your hand.
- romance_enabled && rom_teo >= 2:
    # show: teo pleased center outfit=weekend pose=romance
    Teo takes exactly one photo, of you, and puts the phone away. At the bench above the river he tells you about his father's garden, which he has never told anyone at work.
- else:
    # show: lev pleased center
    Lev is on the bench above the river, as if he knew. He feeds the pigeons and asks about nothing but the leaves.
    Every manager needs one afternoon a month when nobody can reach them. Not for rest - for perspective. # speaker: Lev
}
~ recover(5)
~ motivate(5)
-> ep_4_7

// ------------------------------------------------------------------
// 4.7 "Third night on call" - burnout in the team
// ------------------------------------------------------------------
= ep_4_7
~ episode = "4.7"
# bg: openspace_night
{
- sam_stays:
    # show: sam worried center
    October, 3:12 a.m. You see Sam's name in the incident channel again. Third night in a row.
    He's on call because "he knows the alerts best". He knows them best because he's been on call since August.
- else:
    # show: ira worried center
    October, 3:12 a.m. You see Ira's name in the incident channel again. Third night in a row.
    Since Sam left she's the one who "knows the alerts best". She knows them best because she's been on call since August.
}
Most of the alerts are false: a monitor that cries when the player count dips at night, which it always does.
{
- sam_stays:
    I'm fine. Just tired. Someone has to. # speaker: Sam
- else:
    I'm fine. Really. It's quiet at night anyway. # speaker: Ira
}
{burnout >= 60: You know exactly what "I'm fine, just tired" sounds like from the inside.}
{k_wiki == "wiki_buddy" && not sam_stays: Ira's buddy from the winter texts you: "She won't ask. She never asks since... well, you know."}
* [Take tonight's shift yourself, and on Monday rebuild the rota so nobody does more than one week a month. Fix the false alerts first. #cost: energy 15 #icon: work]
    ~ last_pick = "rota"
    ~ k_oncall = "oc_rota"
    ~ spend_energy(15)
    ~ strain(5)
    You take the pager. Four alerts before dawn, all false. You write down every one of them.
    By Wednesday the night monitor is fixed. By Friday the rota has eight names. Nobody is "the one who knows the alerts" anymore - the alerts are in the wiki, with links that work.
    ~ rep("team", 5)
    {
    - sam_stays:
        ~ rel("sam", 1)
    - else:
        ~ rel("ira", 1)
    }
    ~ gain("leadership", 1)
* [Send them home for three days, starting now. Someone else takes the pager. #icon: social]
    ~ last_pick = "rest"
    ~ k_oncall = "oc_rest"
    Three days off, and the pager goes to the next person on the list - who has the same false alerts and the same three nights ahead of them.
    ~ rep("team", 1)
    {
    - sam_stays:
        ~ rel("sam", 1)
    - else:
        ~ rel("ira", 1)
    }
* [On-call is part of the job. Everyone did it when they were junior. #icon: work]
    ~ last_pick = "job"
    ~ k_oncall = "oc_job"
    {
    - sam_stays:
        In November Sam takes a week of sick leave, then another. In December he answers a recruiter.
        ~ rel("sam", -2)
    - else:
        In November Ira resigns. Her exit interview has one sentence: "Nobody here asks how you are until you leave."
        ~ rel("ira", -3)
    }
    ~ rep("team", -5)
-
# hide: all
# show: lev neutral center
{
- last_pick == "rota":
    You did the night yourself, then fixed the reason for the night. Burnout is rarely about one person. It's about a system that found the one person who won't say no. # speaker: Lev #lev
- last_pick == "rest":
    You saved one person and passed the problem to the next. Kind, and not enough. # speaker: Lev #lev
- else:
    "Everyone did it" is how bad things become traditions. # speaker: Lev #lev
}
~ end_episode()
-> ep_4_8

// ------------------------------------------------------------------
// 4.8 "They call it bullying" - your own style in the mirror
// ------------------------------------------------------------------
= ep_4_8
~ episode = "4.8"
~ temp hard = hard_line_score()
~ temp soft = soft_line_score()
# bg: marta_office
# show: marta worried center
November. The anonymous engagement survey comes back. Marta closes her office door before she says a word.
{
- hard >= 4 && hard > soft:
    Your teams' comments are the worst in the studio. "Decisions come from above, and fast." "You can't disagree with them twice." One says "bullying". # speaker: Marta
    You read the list: the people you moved, the bonuses you recounted, the "that's the job". Each decision made sense. Together they look like a person you didn't mean to be.
    ~ mirror = "hard"
- soft >= 4 && soft > hard:
    Your teams like you. That's the problem. "Never says no." "Problems get quietly fixed and nobody learns anything." "We don't know what they really think." # speaker: Marta
    You read the list: the favours, the cover-ups, the quiet fixes. Each one was kind. Together they look like a person who avoids every hard conversation.
    ~ mirror = "soft"
- else:
    Your scores are good. One comment stands out: "Fair, but we never know how they decide. It feels like a black box." # speaker: Marta
    ~ mirror = "box"
}
How do you want to answer it? # speaker: Marta
* [Stand in front of all four teams, read the worst comments out loud, and say what you'll change. #cost: energy 15 #icon: social]
    ~ last_pick = "public"
    ~ k_mirror = "mr_public"
    ~ spend_energy(15)
    # bg: allhands_hall
    # hide: all
    The room is very quiet while you read. Then you say three concrete things you'll do differently, and that you'll ask again in three months.
    Afterwards two people from Warsaw message you separately. Both say the same thing: "Nobody has ever done that here."
    ~ rep("team", 6)
    ~ gain("leadership", 1)
    ~ gain("communication", 1)
* [Ask Marta for a coach and a proper 360 review. Change quietly, measure it, then talk. #icon: study]
    ~ last_pick = "coach"
    ~ k_mirror = "mr_coach"
    The coach is a former theatre director. In the first session she makes you explain a decision to an empty chair. It's harder than it sounds.
    In February the next survey moves in the right direction. Nobody knows why, which is half the point and half the problem.
    ~ rep("team", 3)
    ~ gain("empathy", 1)
* [It's an anonymous survey. Unhappy people always shout louder. #icon: work]
    ~ last_pick = "dismiss"
    ~ k_mirror = "mr_dismiss"
    # show: marta angry center
    I hoped you'd say something else. # speaker: Marta
    The next survey has twice as many comments. Most of them are about the last survey.
    ~ rep("team", -6)
    ~ rel("marta", -2)
-
# hide: all
# show: lev neutral center
{
- last_pick == "public":
    You looked in the mirror in front of your people. That costs more than any decision this year, and it buys more. # speaker: Lev #lev
- last_pick == "coach":
    Changing quietly is honest work. But people forgive what they see you fix. Let them see some of it. # speaker: Lev #lev
- else:
    Every style becomes a caricature of itself if nobody stops it. You just stopped the only person who tried. # speaker: Lev #lev
}
~ end_episode()
-> warsaw_trip

= warsaw_trip
# hide: all
# bg: station_night
End of November. You take the night train to Warsaw to see the Warsaw teams in person - the first time anyone from your level has visited since spring.
The platform smells of snow and diesel. The conductor checks your ticket by torchlight, because the station is on a scheduled outage too.
# bg: warsaw_office
In the morning the Warsaw office is all glass and hot desks. Through the window the old tower stands among the new ones like a grandfather at a wedding.
{
- k_sam_offer == "so_blessing" || (k_sam_offer == "so_fight" && not sam_stays):
    # show: sam pleased center
    Sam is waiting at the coffee machine with two cups. He works two floors up, at the other studio.
    I told them you were coming. They want to know how you do the three questions. I said you'd explain it better than I do. # speaker: Sam
    ~ rel("sam", 1)
- else:
    The Warsaw leads walk you through their boards. Their problems are the same as Kyiv's, with a different coffee machine.
}
{mirror == "hard": People here choose their words very carefully around you. You notice it, and you notice that you notice.}
{mirror == "soft": Someone asks you, half joking, whether you ever say no. You say no. Everyone laughs, a little too long.}
You take the train back the same night with a notebook full of things nobody would have told you on a video call.
~ rep("team", 2)
~ gain("leadership", 1)
~ spend_energy(10)
-> evening_4b

// ------------------------------------------------------------------
// The weekend before the last decision of the year
// ------------------------------------------------------------------
= evening_4b
{burnout >= 80:
    -> burnout_event_4
}
# bg: cafe_lev_night
# hide: all
# evening
December again. A year and a half since your first day. Your calendar for Saturday is, for once, empty.
{
- romance_enabled && moved_in:
    A message from home: "Don't plan anything. I already did."
- thinking_small:
    You open the note on your phone with the number you wrote down in the summer. What a ten-person studio costs per month. You look at it for a while.
}
* {romance_enabled && moved_in} [Saturday at home. #icon: romance]
    ~ recover(10)
    ~ rest(15)
    # bg: partner_flat
    {
    - rom_dana >= 3:
        # show: dana pleased center outfit=weekend pose=stretch
        Dana planned a day with no plan: a late breakfast, a long walk, and a rule that whoever mentions work washes the dishes. You both wash dishes by four o'clock.
    - rom_ollie >= 3:
        # show: ollie pleased center outfit=weekend pose=cap
        Ollie planned a day of board games he designed himself. Two of them are unplayable. One is brilliant. He's very proud of all three.
    - else:
        # show: teo pleased center outfit=weekend pose=rubbing_neck
        Teo planned a day without phones. He made a box for them with a lid and a label: "LATER".
    }
    ~ motivate(10)
* [Chess and a long talk with Lev. #icon: social]
    ~ recover(5)
    # show: lev pleased center outfit=weekend pose=chess
    Lev doesn't open the chess box. He asks what you'd build if nobody gave you a roadmap.
    You talk for three hours. He takes notes, which he has never done.
    ~ rel("lev", 2)
    ~ lev_offer_seed = true
* [Write down the studio idea properly. One page. #icon: study #cost: energy 10]
    ~ spend_energy(10)
    # bg: home_blackout
    A small studio. One game, not a live service. A team you'd trust with your house keys. The page takes four hours and is better than any roadmap you've written this year.
    ~ gain("business", 1)
    ~ thinking_small = true
    ~ lev_offer_seed = true
* [Sleep twelve hours. #icon: rest]
    ~ rest(30)
    ~ recover(15)
    # bg: home_blackout
    You sleep through the whole morning and feel guilty about it until lunch, and then not at all.
-
-> ep_4_9

= burnout_event_4
# bg: home_blackout
# hide: all
On Saturday you sit in the car outside the office for forty minutes before you realise it's Saturday.
# show: lev worried center
Lev comes when you call, which is the first time you've ever called him.
Three chapters of your life I've watched you do this. Take January off. All of it. Then decide what you want. # speaker: Lev
# hide: all
~ burned_out_ch4 = true
~ energy = 40
~ recover(30)
~ lev_offer_seed = true
-> ep_4_9

// ------------------------------------------------------------------
// 4.9 "The team the AI replaced" - bridge to chapter 5
// ------------------------------------------------------------------
= ep_4_9
~ episode = "4.9"
# bg: viktor_office
# show: viktor neutral center outfit=evening pose=leaning_in
Monday, 9:00. Viktor slides a one-page plan across the table.
Halvard wants ten percent off our costs next year. AI test agents can do eighty percent of manual QA. That's the QA team in Kyiv - nine people. # speaker: Viktor
I want it done by March. You know those people. You'll do it best. # speaker: Viktor
{sam_stays: Sam started in that QA team. He still eats lunch with them on Fridays.}
{k_loophole == "lh_metric": They're the same testers whose bonus you fixed in spring. They trusted that rule. They trust you.}
The agents are real - you've seen the pilot. They're also wrong about one bug in five, and nobody has measured what they miss.
* [Agree to a three-month pilot: the agents run beside the team, five testers retrain to check and train the agents, nobody leaves before the numbers are in. #icon: work]
    ~ last_pick = "pilot"
    ~ k_ai_team = "ai_pilot"
    Viktor bargains for two months and gets three. The pilot shows the agents miss exactly the bugs players hate most - the strange ones.
    Five testers become "QA engineers" and run the agents. Four leave with six months' pay and references you write yourself.
    ~ rep("team", 2)
    ~ rep("leadership_rep", 3)
    ~ gain("business", 1)
* [Refuse to do it. If Viktor wants to cut nine people, he can do it himself. #icon: social]
    ~ last_pick = "refuse"
    ~ k_ai_team = "ai_refuse"
    # show: viktor angry center outfit=evening pose=leaning_in
    I asked you because you'd do it humanely. Now it'll be done by a consultant with a spreadsheet. # speaker: Viktor
    He's right. In March a consultant does it in one afternoon. The testers hear from an email.
    ~ rep("leadership_rep", -5)
    ~ rep("team", 2)
* [Do it fast and clean: the plan as written, announced in one day, generous severance. #icon: work]
    ~ last_pick = "execute"
    ~ k_ai_team = "ai_execute"
    You do it well, by every standard of doing it. Nine meetings in one day. Generous terms. Nobody cries in front of you.
    On the way home you realise you can't remember one of their faces, and that this is the part that scares you.
    ~ rep("leadership_rep", 5)
    ~ rep("team", -4)
    ~ strain(10)
-
# hide: all
# bg: cafe_lev_night
# show: lev neutral center
That evening Lev pours two glasses of something he doesn't sell.
{
- k_ai_team == "ai_pilot":
    You found time for the truth to arrive before the decision. The agents will come anyway. You made sure people came with them. # speaker: Lev #lev
- k_ai_team == "ai_refuse":
    Keeping your hands clean doesn't keep anyone's job. Sometimes the humane thing is to be the one holding the knife carefully. # speaker: Lev #lev
- else:
    Efficient and decent - and something in you went quiet. Listen to that quiet. # speaker: Lev #lev
}
~ end_episode()
-> chapter4_end

= chapter4_end
# show: lev neutral center
So. Four teams, one founder's lighthouse, one survey you didn't want to read. What did this one teach you? # speaker: Lev
{k_ollie_way == "ow_design": Ollie's rules are pinned in three teams now. He pretends not to be proud. # speaker: Lev #lev}
{k_dana_sprint == "ds_honest": Dana delegates now. She told me it was the worst conversation of her year and the most useful. # speaker: Lev #lev}
{k_dana_sprint == "ds_demote": Dana comes here alone on Thursdays. She doesn't talk about work. # speaker: Lev #lev}
{k_sam_offer == "so_blessing": Sam writes to me from Warsaw sometimes. He signs his messages "an alumnus". # speaker: Lev #lev}
{k_lighthouse == "lh_sunset": Rina came in last week. She said you're the only one who ever made her glad to lose something. # speaker: Lev #lev}
{k_mirror == "mr_public": People are still talking about the survey you read out loud. Good talk, mostly. # speaker: Lev #lev}
{k_oncall == "oc_job" && not sam_stays: The engineer who left - Ira. I hope someone asks how she is now. # speaker: Lev #lev}
{burned_out_ch4: Three winters, three walls. Next year, choose a life that doesn't need the wall. # speaker: Lev #lev}
{
- burnout >= 50:
    # show: lev worried center
    You're running four teams on fumes. Fumes are not a strategy. # speaker: Lev #lev
- burnout < 20:
    You look rested. For you, that's a scandal. # speaker: Lev #lev
}
# show: lev pleased center
{
- thinking_small || lev_offer_seed:
    One more thing. You've been thinking about a small studio of your own. Don't deny it - you wrote the number on my napkin in July. # speaker: Lev
    If you ever do it, I'll be your first investor. Not much money. Some. And all of my mistakes, for free. # speaker: Lev
    ~ lev_offer = true
- else:
    One more thing. You're good at running other people's companies. One day you should find out if you'd be good at running your own. # speaker: Lev
}
To the fourth chapter. # speaker: Lev
# hide: all
# chapter_end: 4
Four teams shipped a year of Driftline. You learned what kind of manager you are - and maybe what kind you want to be.
-> chapter5

// ------------------------------------------------------------------
// Style scores for the mirror episode (4.8): count hard-line and conflict-avoiding choices.
// ------------------------------------------------------------------
=== function hard_line_score() ===
~ temp n = 0
{ k_allhands == "push":
    ~ n = n + 1
}
{ k_wiki == "wiki_tough":
    ~ n = n + 1
}
{ k_ollie_bonus == "ob_rules":
    ~ n = n + 1
}
{ k_cancel == "cx_defend":
    ~ n = n + 1
}
{ k_ollie_way == "ow_replace":
    ~ n = n + 1
}
{ k_dana_sprint == "ds_demote":
    ~ n = n + 1
}
{ k_loophole == "lh_punish":
    ~ n = n + 1
}
{ k_oncall == "oc_job":
    ~ n = n + 1
}
{ k_showcase == "sc_crunch":
    ~ n = n + 1
}
{ k_blackout == "bo_office":
    ~ n = n + 1
}
~ return n

=== function soft_line_score() ===
~ temp n = 0
{ k_friend_rules == "favour":
    ~ n = n + 1
}
{ sam_memo_covered:
    ~ n = n + 1
}
{ k_ollie_bonus == "ob_quiet":
    ~ n = n + 1
}
{ k_sam_memo == "memo_quiet":
    ~ n = n + 1
}
{ k_installs == "in_takeover":
    ~ n = n + 1
}
{ k_dana_sprint == "ds_cover":
    ~ n = n + 1
}
{ k_loophole == "lh_ignore":
    ~ n = n + 1
}
{ k_ollie_way == "ow_defend":
    ~ n = n + 1
}
{ k_lighthouse == "lh_keep":
    ~ n = n + 1
}
{ k_oncall == "oc_rest":
    ~ n = n + 1
}
~ return n
