// Chapter 3 - The Milestone, part B: episodes 3.5-3.9, the second evening, the chapter end.

=== chapter3b ===
-> ep_3_5

// ------------------------------------------------------------------
// 3.5 "Installs up" - metrics
// ------------------------------------------------------------------
= ep_3_5
~ episode = "3.5"
# bg: qa_lab
# show: sam pleased center
Wednesday. Sam has been waiting at your desk since nine with a printout, which nobody at Kettlefish has done since 2019.
Installs are up forty percent since the showcase! I made a chart for Viktor's board deck. He wants it by tomorrow. # speaker: Sam
The chart is clean and the line goes up. You look closer. Most of the new installs come from one store region, on one day, and their first session is under a minute.
{k_showcase == "sc_scripted": And the showcase everyone is talking about is the one that "faked it". Forty percent more installs after a scandal is possible. It's also strange.}
{k_sam_asleep == "talked": Sam brings you things early now. This is early. It's also wrong, and he doesn't know it yet.}
* [Sit with Sam and ask him three questions about the data until he finds the problem himself. #cost: energy 5 #icon: work]
    ~ last_pick = "teach"
    ~ k_installs = "in_teach"
    ~ spend_energy(5)
    Where did they come from? What did they do in the first session? Did they come back on day two? # speaker: You
    By the third question Sam goes quiet. Half the "growth" is the store featuring the game for one day in one region. A third of the rest is a bot farm.
    # show: sam worried center
    So the real number is eight percent. That's... still good? # speaker: Sam
    It's good and it's true. That's the best kind of good. # speaker: You
    He rebuilds the chart himself and presents it to Viktor with a footnote about the bots. Viktor asks him two questions. He answers both.
    ~ rel("sam", 2)
    ~ gain("leadership", 1)
    ~ rep("leadership_rep", 2)
    ~ sam_grows = true
* [Fix the chart yourself tonight and send it to Viktor. Faster and safer. #cost: energy 10 #icon: work]
    ~ last_pick = "takeover"
    ~ k_installs = "in_takeover"
    ~ spend_energy(10)
    You rebuild it by midnight: eight percent real growth, the store spike and the bots separated. Viktor uses it without changes.
    Sam sees the new chart in the board deck with your name on it. He says "thanks, that's much better" and stops making charts for a while.
    ~ rel("sam", -1)
    ~ gain("analytics", 1)
    ~ rep("leadership_rep", 3)
* [Let him send it. The numbers are what the system shows - it's not his job to audit the store. #icon: work]
    ~ last_pick = "as_is"
    ~ k_installs = "in_as_is"
    The forty percent goes into the board deck. Two weeks later Halvard's own analyst asks why retention for the "new players" is zero. Viktor asks who made the chart.
    ~ rep("leadership_rep", -4)
    ~ rel("sam", -1)
    ~ rel("viktor", -1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "teach":
    Three questions, and he found it himself. Slower than doing it for him, I know. Now count how many charts he'll bring you this year. # speaker: Lev #lev
- last_pick == "takeover":
    The chart was right, and Sam stopped making charts. Did you notice the second part? # speaker: Lev #lev
- else:
    Numbers that go up with no reason are a question, not an answer. And the person who sends the answer owns it - Sam, and you, who let him. # speaker: Lev #lev
}
~ end_episode()
-> ep_3_6

// ------------------------------------------------------------------
// 3.6 "41 percent" - AI and accountability
// ------------------------------------------------------------------
= ep_3_6
~ episode = "3.6"
# bg: openspace_day
# show: rina neutral center outfit=weekend pose=sketching
Two weeks later. Rina, the founder, stops by your desk in person, which she does about once a year.
I read Sam's churn memo. "Forty-one percent of players who quit in Season 2 quit because of the inventory limit." That's exactly what I've been saying for a year. We'll remove the limit in Season 3. # speaker: Rina
She leaves before you can answer. You open the memo.
It's well written. The forty-one percent has no query behind it. The source line says "analysis of player feedback", and the feedback file has nine hundred rows, none of which mention the inventory.
# show: sam worried left
I asked the AI to summarise the feedback and find the top reason. It said forty-one percent. It sounded right. # speaker: Sam
{sam_grows: He says it quietly, like someone who knows exactly which three questions you're about to ask.}
{k_sam_asleep == "ignored": You remember the AI report he sent without reading, back in November. This is the same mistake, a size bigger.}
Removing the limit means three weeks of work and a different economy - right after a dupe.
* [Go to Rina with Sam today: the number is wrong, here is what we actually know, and here is how we'll find out properly. #icon: work]
    ~ last_pick = "correct"
    ~ k_sam_memo = "memo_correct"
    # bg: marta_office
    # show: rina angry center
    # show: sam worried left
    Rina listens with her arms folded. Sam explains the mistake himself, badly at first, then clearly.
    # show: rina neutral center
    So we don't know why they quit. # speaker: Rina
    Not yet. In two weeks we will. # speaker: You
    She gives you the two weeks. The real top reason turns out to be the dive tutorial. The inventory is fourth.
    ~ rel("sam", 1)
    ~ rel("rina", 1)
    ~ rep("leadership_rep", 3)
    ~ gain("communication", 1)
* [Fix the memo quietly and send Rina "a corrected version" without explaining. #icon: work]
    ~ last_pick = "quiet"
    ~ k_sam_memo = "memo_quiet"
    You send a corrected memo: "the main reasons are still being researched". Rina reads only the first version. The inventory limit goes into the Season 3 plan anyway.
    Three weeks of the team's time go to a feature built on a number nobody calculated.
    ~ rep("team", -3)
    ~ rel("sam", 1)
* [Cover for Sam: the direction is right even if the number isn't. Let the plan go ahead. #icon: social]
    ~ last_pick = "cover"
    ~ k_sam_memo = "memo_cover"
    ~ sam_memo_covered = true
    You tell Sam not to worry. The inventory limit goes into the plan.
    In March Halvard's analyst asks for the query behind "forty-one percent". There isn't one. The memo has Sam's name on it and your approval under it.
    ~ rel("sam", 1)
    ~ rep("leadership_rep", -4)
    ~ rep("publisher", -3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "correct":
    The machine guessed, the person signed, and the founder believed. You put a real question back in the middle. That's what analysts are for now. # speaker: Lev #lev
- last_pick == "quiet":
    And the feature? Still in the plan? Then you fixed a paragraph. She needed to hear the word "wrong" from you. # speaker: Lev #lev
- else:
    You protected Sam today and exposed him tomorrow, with your name next to his. Covering isn't kindness when the bill comes later. # speaker: Lev #lev
}
~ end_episode()
-> ep_3_7

// ------------------------------------------------------------------
// 3.7 "Read the wiki" - the toxic expert and the newcomer
// ------------------------------------------------------------------
= ep_3_7
~ episode = "3.7"
# bg: platform_corner
# show: ira worried center
A new engineer starts on the platform team: Ira Melnyk, short black hair, a silver nose stud, a backpack she doesn't take off for the first three days.
On Thursday she finds you by the coffee machine.
Can I ask you something? Not about code. # speaker: Ira
I asked Ollie four questions this week. Every time he said "read the wiki". The wiki is from 2022. Half of it describes servers we turned off. # speaker: Ira
Today in the channel he wrote "some people should learn to search before they ask". Everyone saw it. # speaker: Ira
{
- eng_role():
    She's on your team. Ollie is your lead. You're the only person on platform who is neither.
- else:
    She's not on your team. But your event runs on her work, and she asked you because, as she says, "you seem to be the one who asks questions too".
}
{k_ollie_bonus == "ob_quiet": Since the bonus, Ollie has been answering everyone a little faster and a little ruder.}
* [Talk to Ollie alone: he's right about the wiki and wrong about the person, and the channel message needs fixing. #icon: social]
    ~ last_pick = "ollie_talk"
    ~ k_wiki = "wiki_talk"
    # hide: all
    # show: ollie angry center
    She has to learn to find things herself. Nobody spoon-fed me. # speaker: Ollie
    Nobody wrote you a wiki that lies, either. # speaker: You
    # show: ollie worried center
    He rolls his chair back to his desk without answering. The next morning he posts in the channel: "Yesterday's message was rude. Ira, ask me anything. The wiki is wrong about the matchmaking servers - I'll fix that page today."
    ~ rel("ollie", 1)
    ~ rel("ira", 2)
    ~ gain("empathy", 1)
* [Set a team rule: every newcomer gets a buddy for a month, and every "read the wiki" answer comes with a link that works. #icon: work]
    ~ last_pick = "buddy"
    ~ k_wiki = "wiki_buddy"
    The rule takes one meeting. Ira gets a buddy - not Ollie. Ollie gets the job of fixing the five worst wiki pages, which he does in two days, complaining loudly about how bad they were.
    ~ rel("ira", 1)
    ~ rep("team", 3)
    ~ gain("organisation", 1)
* [Tell Ira that's just how Ollie is. He's brilliant; she'll get used to him. #icon: social]
    ~ last_pick = "tough"
    ~ k_wiki = "wiki_tough"
    # show: ira angry center
    Right. Thanks. # speaker: Ira
    She stops asking questions in the channel. In two weeks she spends a whole day fixing a bug that Ollie would have explained in two minutes.
    ~ rel("ira", -2)
    ~ rep("team", -2)
    ~ ira_quiet = true
-
# hide: all
# show: lev neutral center
{
- last_pick == "ollie_talk":
    You let him fix it where he broke it. Ollie is stubborn, but he isn't cruel. Somebody just had to tell him how it sounded. # speaker: Lev #lev
- last_pick == "buddy":
    So Ollie is fixing the wiki he was shouting about? I like that. And the next newcomer gets a person to ask, whatever mood everyone is in. # speaker: Lev #lev
- else:
    "That's just how he is" means "I won't do anything". Ira heard it exactly like that. So did everyone she'll tell. # speaker: Lev #lev
}
~ end_episode()
-> ep_3_8

// ------------------------------------------------------------------
// 3.8 "Lights out" - delivery under constraints
// ------------------------------------------------------------------
= ep_3_8
~ episode = "3.8"
# bg: street_generator
February. The power schedule changes every morning. Four hours on, four off, sometimes less.
Milestone five is due on Friday: the release candidate for Deep Water, with crew retention {k_milestone == "ms_concede": already in|in it, as promised to Helen}.
# bg: office_winter
# show: viktor angry center outfit=weekend pose=on_phone
Viktor calls you on Tuesday morning from somewhere with a lot of wind.
Half the team has no power at home. The office has a generator for twelve people and diesel for three days. Friday doesn't move. Tell me how. # speaker: Viktor
{k_showcase == "sc_crunch": The team hasn't fully recovered from the showcase crunch. Two people are still on sick leave.}
{ira_quiet: Ira hasn't asked anyone anything for a month. You suspect she's stuck on something.}
* [Move the twelve people the build needs most into the office. Everyone else on light tasks. You stay till Friday. #cost: energy 25 #icon: work]
    ~ last_pick = "office"
    ~ k_blackout = "bo_office"
    ~ spend_energy(25)
    ~ strain(10)
    Twelve people, one generator, sleeping bags in the meeting room. Lev sends a thermos of soup every evening without being asked.
    The release candidate goes to Halvard on Friday at 23:50.
    ~ rep("publisher", 5)
    ~ rep("leadership_rep", 3)
    ~ gain("organisation", 1)
* [Call Helen today: the city is dark, here is what will be ready Friday, the rest Tuesday. #icon: work]
    ~ last_pick = "scope"
    ~ k_blackout = "bo_scope"
    # hide: all
    # show: helen neutral center pose=video_call
    {
    - k_milestone == "ms_contract":
        Helen remembers who showed her the appendix calmly in January. She asks one question about the Tuesday part, writes the date with her fountain pen, and agrees.
        ~ rep("publisher", 2)
        ~ rel("helen", 1)
    - else:
        Helen listens, asks for it in writing, and copies her VP. She agrees to Tuesday - with a penalty clause.
        ~ rep("publisher", -3)
    }
    The team works their normal power windows. Nobody sleeps in the office.
    ~ rep("team", 4)
    ~ gain("business", 1)
* [Rotate shifts around the power schedule. Everyone works their light hours, at home or in the office. #cost: energy 10 #icon: work]
    ~ last_pick = "shifts"
    ~ k_blackout = "bo_shifts"
    ~ spend_energy(10)
    You build the rota on a whiteboard: who has power when, who takes the office slot, who reviews whose work. It changes three times a day, and you change it three times a day.
    {
    - ira_quiet:
        On Wednesday night the build breaks on the netcode Ira has been stuck on alone. It costs a day. The candidate goes on Saturday.
        ~ rep("publisher", -2)
    - else:
        Ira takes the 3 a.m. slot by choice - "it's quiet and the lights are on" - and finds the bug that would have broken the build.
        ~ rel("ira", 1)
        ~ rep("publisher", 3)
    }
    ~ rep("team", 3)
    ~ gain("leadership", 1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "office":
    You delivered, and you did it in sleeping bags. Some weeks need that. Make sure the team remembers the soup, not the floor. # speaker: Lev #lev
- last_pick == "scope":
    You had bad news on Tuesday, and you told her on Tuesday. She could still do something with it. On Friday night she could only have been angry. # speaker: Lev #lev
- else:
    Show me that rota. Oh. I haven't seen anything that ugly since 1998. Don't throw it away, you'll need it again. # speaker: Lev #lev
}
~ end_episode()
-> evening_3b

// ------------------------------------------------------------------
// The weekend after the milestone
// ------------------------------------------------------------------
= evening_3b
{burnout >= 80:
    -> burnout_event_3
}
# bg: openspace_night
# hide: all
# evening
Saturday. The milestone is with Halvard. The power is back for the whole weekend, which feels like a holiday.
{
- romance_enabled && rom_dana >= 2:
    Dana: "Come to mine. I'll cook. Bring nothing. Stay as long as you like."
- romance_enabled && rom_ollie >= 2:
    Ollie: "My place. I bought a second mug. That's a big step for me."
- romance_enabled && rom_teo >= 2:
    Teo: "My flat, my balcony, my terrible cooking. No phones. I'm serious."
- romance_enabled && (rom_dana == 1 or rom_ollie == 1 or rom_teo == 1):
    Your phone lights up with a message you were hoping for: "Walk by the river tomorrow? Morning, before the city wakes up."
}
* {romance_enabled && rom_dana >= 1} [A day with Dana. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: riverside_evening
    # show: dana pleased center outfit=weekend pose=stretch
    {rom_dana >= 2:
        She runs, you walk, and you meet at the bridge. In the evening she cooks pasta badly and laughs at herself without hating the laugh.
        Stay. Not "one drink". Stay. # speaker: Dana
        You do. The door closes, and the weekend belongs to nobody else.
    - else:
        She runs ahead and waits for you at the bridge, stretching like she's not waiting. You walk the rest of the way together, slower than either of you walks alone.
    }
    ~ rom_dana = MIN(rom_dana + 1, 3)
    ~ rel("dana", 1)
    ~ motivate(10)
    ~ recover(5)
* {romance_enabled && rom_ollie >= 1} [A day with Ollie. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: partner_flat
    # show: ollie pleased center outfit=weekend pose=cap
    {rom_ollie >= 2:
        The second mug has your name on it, written in marker, badly. He made coffee before you woke up and pretends that's normal for him.
        I don't do this. Having someone's mug. I'd like to keep doing it. # speaker: Ollie
    - else:
        You walk by the river at seven in the morning. He talks about nothing for an hour and never once checks the server alerts.
    }
    ~ rom_ollie = MIN(rom_ollie + 1, 3)
    ~ rel("ollie", 1)
    ~ motivate(10)
    ~ recover(5)
* {romance_enabled && rom_teo >= 1} [A day with Teo. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: partner_flat
    # show: teo pleased center outfit=weekend pose=rubbing_neck
    {rom_teo >= 2:
        His phone is in a drawer. He checks the drawer twice in the first hour and then forgets it exists.
        This is the longest I've gone without posting anything since 2014. I don't miss it. I'd miss this. # speaker: Teo
    - else:
        He meets you at the river with two coffees and no plan. One of the coffees is already half gone.
    }
    ~ rom_teo = MIN(rom_teo + 1, 3)
    ~ rel("teo", 1)
    ~ motivate(10)
    ~ recover(5)
* [Chess at Lev's café. #icon: social]
    ~ recover(5)
    ~ rest(10)
    # bg: cafe_lev
    # show: lev pleased center outfit=weekend pose=chess
    Lev holds a knight up to the light as if it might confess something.
    A knight is the only piece that doesn't go straight. Managers should study it more. # speaker: Lev
    He beats you in twenty-four moves, which he says is progress.
    ~ rel("lev", 1)
    ~ lev_hint = true
* [Sleep, then a long walk alone. #icon: rest]
    ~ rest(25)
    ~ recover(10)
    # bg: riverside_evening
    You walk for three hours without headphones. By the end you remember what you think about when nobody needs anything from you.
-
-> ep_3_9

= burnout_event_3
# bg: home_blackout
# hide: all
On Saturday morning you can't remember the word for "spoon". By afternoon you can't remember why it matters.
# show: marta worried center
Marta comes to your flat herself, with oranges and a face you haven't seen on her.
You're off on Monday and Tuesday. Not working from home - off. I signed the form already. # speaker: Marta
# hide: all
~ burned_out_ch3 = true
~ energy = 40
~ recover(25)
~ rep("team", -3)
-> ep_3_9

// ------------------------------------------------------------------
// 3.9 "Project cancelled" - the sponsor decides
// ------------------------------------------------------------------
= ep_3_9
~ episode = "3.9"
# bg: viktor_office
# show: viktor neutral right outfit=evening pose=leaning_in
# show: rina worried left
Tuesday, 18:30. Viktor and Rina, together, in Viktor's office. Rina has taken the chair by the window, as far from him as the room allows. Both of them are being very polite.
Halvard cut next year's budget by a third. We have to cancel one project. # speaker: Viktor
{
- eng_role():
    It's the netcode rewrite - the platform project Ollie has been building since summer. Or it's Live Events' Season 4 calendar. One of them goes. # speaker: Viktor
- else:
    It's Live Events' Season 4 calendar - your team's whole plan for next year. Or it's Ollie's netcode rewrite. One of them goes. # speaker: Viktor
}
Rina wants to keep the netcode. Viktor wants to keep the events, because events pay. They want to hear you before they decide.
{
- leadership_rep >= 60:
    You realise they called you because your word counts with both of them now.
- leadership_rep < 40:
    You realise they called you to tell you, not to ask you. They're being polite about it.
}
{read_contract: You remember page thirty-one: if Halvard cuts the budget, milestone payments already earned are protected. The money for March isn't at risk. Only next year's is.}
~ check_used = false
* [Make the case with numbers: what each project earns, what each one protects, and a way to keep a smaller version of both. #check: business 5 #icon: work]
    ~ check_used = true
    ~ last_pick = "case"
    {check_result:
        ~ k_cancel = "cx_both"
        You put two lines on Viktor's whiteboard: what events earn, and what players lose if the netcode keeps lagging. Then a third: half of each, phased.
        {read_contract: And the March milestone money is protected by the contract - I checked. We're cutting next year, not this one. # speaker: You}
        # show: rina neutral left
        Rina takes the marker from you and draws a line through the middle of the board.
        Half the calendar and half the rewrite. We'll hate it equally. That's usually the right answer. # speaker: Rina
        ~ rep("leadership_rep", 5)
        ~ rep("team", 3)
        ~ rel("rina", 1)
        ~ rel("viktor", 1)
        ~ gain("business", 1)
    - else:
        ~ k_cancel = "cx_lost"
        You start with numbers. Viktor stops you at the second line.
        These are your team's numbers. Of course they say your team. # speaker: Viktor
        {eng_role(): They cancel the netcode rewrite.|They cancel the Season 4 calendar.} You leave the office knowing you were right and that it didn't matter.
        ~ rep("leadership_rep", -3)
        ~ strain(5)
    }
* [Recommend cancelling your own project. The other one matters more to the company. #icon: work]
    ~ last_pick = "own"
    ~ k_cancel = "cx_own"
    {eng_role(): The netcode can wait a year. The events pay the salaries.|The events can be smaller. Without the netcode the game lags, and no event fixes lag.} # speaker: You
    # show: viktor neutral right outfit=evening pose=leaning_in
    Viktor puts his pen down.
    Most people come in here and defend their turf. Noted. # speaker: Viktor
    You still have to tell your team tomorrow.
    ~ rep("leadership_rep", 6)
    ~ rep("team", -4)
    ~ rel("viktor", 2)
    ~ gain("leadership", 1)
* [Defend your team's project, firmly. It's your job to protect your people's work. #icon: work]
    ~ last_pick = "defend"
    ~ k_cancel = "cx_defend"
    {
    - leadership_rep >= 55:
        They listen, because it's you. Your project survives. The other one is cancelled, and its team knows by Thursday whose argument won.
        ~ rep("team", 4)
        ~ rep("leadership_rep", -2)
        {
        - eng_role():
            ~ rel("dana", -1)
        - else:
            ~ rel("ollie", -2)
        }
    - else:
        They listen politely and cancel your project anyway. At least your team hears from you that you fought for it.
        ~ rep("team", 3)
        ~ rep("leadership_rep", -3)
    }
-
# hide: all
# show: lev neutral center
{
- k_cancel == "cx_both":
    Half and half, and they both hate it? Good. They were ready for feelings, and you came with numbers. And some luck. Don't forget the luck. # speaker: Lev #lev
- k_cancel == "cx_lost":
    The right argument, made from the wrong chair. When it's your own team's money, bring someone else's numbers too. # speaker: Lev #lev
- k_cancel == "cx_own":
    You argued against your own team because it was right for the company. That's the moment you stopped being a team lead in Viktor's eyes. Now go and tell your team well. # speaker: Lev #lev
- else:
    You fought for your people, and they'll remember it. The other team is telling the same story, only you're the villain in it. # speaker: Lev #lev
}
~ end_episode()
-> chapter3_end

= chapter3_end
# bg: cafe_lev_night
# show: lev neutral center
March. Deep Water launches on a Thursday. The servers hold. The dive tutorial is still the main reason people quit, and now you know it.
So. Milestones, publishers, a founder with a favourite number. What did this one teach you? # speaker: Lev
{k_milestone == "ms_contract": You read the contract and kept the relationship. Helen will remember both. # speaker: Lev #lev}
{k_milestone == "ms_concede": Helen got two weeks for free. Next time she'll ask for three. # speaker: Lev #lev}
{k_showcase == "sc_scripted": The fake dive is still on the internet. It will be there when you're old. # speaker: Lev #lev}
{k_dupe == "dupe_quiet": Players still call it "the silent wipe". Silence has a long memory. # speaker: Lev #lev}
{k_ollie_bonus == "ob_bonus_rule": Ollie still has your page with the bonus and the rule. He showed it to Ira. # speaker: Lev #lev}
{k_sam_memo == "memo_correct": Sam asked me last week how to check an AI's numbers. That's your doing. # speaker: Lev #lev}
{sam_memo_covered: Watch what happens to people you cover for. They learn that someone always will. # speaker: Lev #lev}
{k_wiki == "wiki_tough": And the new engineer, Ira. Nobody hears from her. That's not the same as her being fine. # speaker: Lev #lev}
{burned_out_ch3: You hit the wall this winter. {burned_out_ch2: That's the second time. Twice is a pattern.|Take it as a warning, there won't be many.} # speaker: Lev #lev}
{
- burnout >= 50:
    # show: lev worried center
    You're managing a team and running on empty. The team will copy the empty part first. # speaker: Lev #lev
- burnout >= 20:
    You look like someone who slept in an office this winter. Sleep at home in spring. # speaker: Lev #lev
}
{
- romance_enabled && rom_dana >= 3:
    Dana came in this morning for two coffees. She didn't say who the second one was for. She didn't need to. # speaker: Lev
- romance_enabled && rom_ollie >= 3:
    Ollie told me he bought a second mug. For Ollie that's a wedding. # speaker: Lev
- romance_enabled && rom_teo >= 3:
    Teo hasn't posted in two weeks. His followers think he's sick. I think he's happy. # speaker: Lev
}
# show: lev pleased center
To the third chapter. The next one gives you more teams and fewer excuses. # speaker: Lev
# hide: all
# chapter_end: 3
Deep Water is live. Your team made its milestone. So did you.
-> chapter4
