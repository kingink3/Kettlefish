// Chapter 1 - The Analyst, part B: episodes 1.5-1.8, the weekend for Ollie, evening 2, track choice, chapter end.

=== chapter1_part2 ===
-> ep_1_5

// ------------------------------------------------------------------
// 1.5 "Fix the numbers" - truth upward
// ------------------------------------------------------------------
= ep_1_5
~ episode = "1.5"
# bg: warroom
# show: teo neutral right
The anniversary campaign brought thirty thousand new players in a week. It also brought a wave of refunds from a broken bundle that charged some people twice.
On Thursday Viktor presents the campaign at the publisher's milestone review. Helen will be there. Teo has the slide open before you sit down.
{helen_burned: After the leaderboard story, Helen checks every number twice.}
Can you make the chart without the refund spike? It's a one-off. It's noise. It's not the campaign's fault the bundle broke. # speaker: Teo
{went_to_meetup: You think of the boy with the captain hat. Some of those refunds belonged to his parents.}
Dana doesn't look up from her screen.
# show: dana neutral left
Refunds are revenue we didn't earn. Hide them once, and you'll be hiding them every quarter. # speaker: Dana
# show: teo worried right
Nobody is hiding anything. I'm asking for context. # speaker: Teo
{studied_sql: The window functions from that Thursday night suddenly look very useful.}
* [Show the full numbers and add one line explaining the refund spike. #icon: work]
    ~ last_pick = "full"
    ~ k_teo_numbers = "full"
    # show: teo angry right
    You're going to make the campaign look like a failure. # speaker: Teo
    It brought in thirty thousand players. The bundle cost us some. Both are true, and Viktor should hear both from us, not from Helen. # speaker: You
    On Thursday Viktor uses your slide. Helen asks about the bundle. Viktor has the answer ready in one sentence, because it's on the slide.
    ~ rep("leadership_rep", 3)
    ~ rep("publisher", 3)
    ~ rel("helen", 1)
    ~ rel("teo", -1)
    ~ rel("dana", 1)
    ~ gain("business", 1)
* [Remove the refunds but put the full number in a footnote. #icon: work]
    ~ last_pick = "footnote"
    ~ k_teo_numbers = "footnote"
    # show: teo pleased right
    Perfect. Nobody reads footnotes. # speaker: Teo
    Helen reads footnotes. She reads this one out loud, fountain pen in hand. Viktor's face doesn't move, which is worse than if it did.
    ~ rel("teo", 1)
    ~ rep("leadership_rep", -3)
    ~ rep("publisher", -5)
    ~ rel("helen", -1)
* [Rebuild the chart so refunds sit with the broken bundle, not the campaign. #req: analytics>=5 #icon: work]
    ~ last_pick = "rebuilt"
    ~ k_teo_numbers = "rebuilt"
    You split the campaign and the bundle into two clean lines. The campaign looks good. The bundle looks exactly like what it was: a bug with a price tag.
    # show: teo pleased right
    That's... actually fair to everyone. How did you do that? # speaker: Teo
    # show: dana pleased left
    Show me the query later. I want to steal it. # speaker: Dana
    ~ rel("teo", 1)
    ~ rel("dana", 1)
    ~ rep("leadership_rep", 5)
    ~ rep("publisher", 3)
    ~ gain("analytics", 1)
* [Refuse, and tell Marta that Teo asked you to hide refunds. #icon: work]
    ~ last_pick = "escalate"
    ~ k_teo_numbers = "escalated"
    # hide: all
    # show: marta worried center
    Marta listens, then sighs.
    I'll talk to him. But next time talk to him first. He's not a villain. He's scared of Viktor, like everyone with a slide on Thursday. # speaker: Marta
    ~ rel("teo", -2)
    ~ rel("marta", 1)
-
# hide: all
{
- last_pick == "full" || last_pick == "rebuilt":
    So Helen heard the bad number from you. I once let a publisher find one without me. We talked about nothing else for a year. # speaker: Lev #lev
- last_pick == "footnote":
    A footnote is a hiding place with a receipt. Someone always reads it, and then they wonder what else is down there. # speaker: Lev #lev
- else:
    You were right about the numbers. You skipped the person. Next time say it to Teo's face first - he deserves the chance to change his mind. # speaker: Lev #lev
}
~ end_episode()
-> weekend_ollie

// ------------------------------------------------------------------
// 1.6 "Just this weekend" - rescue a peer's project
// ------------------------------------------------------------------
= weekend_ollie
~ episode = "1.6"
# bg: openspace_night
# show: ollie worried center
Friday, 19:40. Ollie hasn't left his desk since lunch. Three empty energy drink cans form a small fortress around his keyboard.
The latency pipeline died. Monday morning I present netcode numbers to Viktor, and I have no numbers. # speaker: Ollie
{helped_sam: And the duplication bug Sam found? Same pipeline. If I can't measure latency, I can't prove the fix works. # speaker: Ollie}
{rom_ollie == 1: He doesn't ask straight away. He just looks at you, then at the empty chair next to him.}
Could you give me the weekend? Just this one. I'll owe you forever. Or at least until the next weekend. # speaker: Ollie
* [Help on Saturday, and say clearly that Sunday is yours. #icon: work #cost: energy 15]
    ~ last_pick = "boundary"
    ~ helped_ollie = true
    ~ spend_energy(15)
    ~ strain(3)
    ~ rel("ollie", 1)
    ~ gain("technical", 1)
    Saturday, then. Sunday I'm offline. Really offline. # speaker: You
    # show: ollie pleased center
    Deal. One day with you beats three days alone with this thing. # speaker: Ollie
    By Saturday night the pipeline limps along. Ollie fixes the rest on Sunday and sends you a single message: "it lives".
    On Sunday your phone stays face down, and you feel slightly guilty, and then you don't.
    ~ recover(5)
* [Give him the whole weekend. #icon: work #cost: energy 30]
    ~ last_pick = "all_in"
    ~ k_weekend_for_ollie = true
    ~ helped_ollie = true
    ~ spend_energy(30)
    ~ strain(12)
    ~ rel("ollie", 2)
    ~ gain("technical", 1)
    Two days of logs, cold pizza and Ollie's terrible playlists. You learn more about networks in forty hours than in your whole life before.
    On Sunday at 23:00 the graphs come back to life. Ollie stands up and does a short, terrible victory dance.
    {romance_enabled && rom_ollie == 1:
        # show: ollie pleased center
        Then he sits back down, rubs his eyes, and for a second rests his head on your shoulder.
        I owe you. Not pizza - something real. Dinner. Next week. # speaker: Ollie
        ~ rom_ollie = 2
    - else:
        # show: ollie pleased center
        I owe you. Seriously. Anything you need from the platform team, you ask me first. # speaker: Ollie
    }
* [Find the root cause tonight instead of patching it all weekend. #check: technical 3 #cost: energy 10 #icon: work]
    ~ last_pick = "check"
    ~ check_used = true
    ~ spend_energy(10)
    {check_result:
        You don't patch. You read the pipeline from the first line, like a crime scene.
        At 22:15 you find it: a timezone bug in one join that only breaks after the clocks change. One line. The pipeline is green by midnight.
        # show: ollie pleased center
        One line. I spent six hours on it. Who ARE you? # speaker: Ollie
        ~ rel("ollie", 2)
        ~ gain("technical", 1)
        ~ rest(10)
        ~ helped_ollie = true
    - else:
        You chase a theory about the message queue until 3 a.m. It's wrong. It's beautifully, thoroughly wrong.
        On Saturday you're useless. Ollie fixes it alone on Sunday - it was a timezone bug.
        # show: ollie worried center
        Thanks for trying. Next time maybe don't bet the whole night on a hunch. # speaker: Ollie
        ~ spend_energy(15)
        ~ strain(8)
    }
* [Say no, and suggest he tell Viktor the numbers will be late. #icon: rest]
    ~ last_pick = "no"
    ~ rest(10)
    # show: ollie angry center
    Viktor doesn't do "late". He does "who's responsible". Forget it, I'll manage. # speaker: Ollie
    He manages. On Monday he looks like a ghost, and he doesn't sit next to you at lunch.
    ~ rel("ollie", -1)
    ~ gain("organisation", 1)
-
# hide: all
{
- last_pick == "boundary":
    Saturday for him, Sunday for you. And the pipeline still came back. Remember that when somebody tells you it needs the whole weekend. # speaker: Lev #lev
- last_pick == "all_in":
    A good weekend for Ollie, a bad one for your battery. Once is generosity. Twice is a habit. Three times is your job description. # speaker: Lev #lev
- last_pick == "check":
    {check_result:
        He was chasing symptoms, and you read it from the first line. It could have gone the other way, you know that? I'd still have told you to try. # speaker: Lev #lev
    - else:
        Good instinct, bad odds. Next time ask yourself what it costs if the hunch is wrong - before midnight, not after. # speaker: Lev #lev
    }
- else:
    You didn't owe him a weekend. But he went to Viktor alone. An hour of your Friday would have changed his Monday. # speaker: Lev #lev
}
~ end_episode()
-> ep_1_7

// ------------------------------------------------------------------
// 1.7 "Rate your colleagues" - personal gain
// ------------------------------------------------------------------
= ep_1_7
~ episode = "1.7"
# bg: viktor_office
# show: viktor neutral center
Performance review season. Viktor calls you in personally. He never does that with juniors.
{viktor_first == "owned": You fixed my board slide. I remember useful people. # speaker: Viktor}
{viktor_first == "angry": He looks at you like he's trying to remember where he saw you before. You know exactly where.}
We're building a Live Events team. One of you two analysts will lead it. # speaker: Viktor
I want your honest view of Dana. Strictly between us. # speaker: Viktor
# show: viktor pleased center
Honest feedback is a leadership trait, {player_name}. I notice who has it. # speaker: Viktor
The room is very quiet. Somewhere outside, a printer jams.
* [Give a fair, specific picture: her strengths and where she struggles. #icon: work]
    ~ last_pick = "fair"
    ~ k_rated_dana = "fair"
    Dana finds problems nobody else sees, and she's usually right. She's less patient when she has to explain them, and some people stop listening. # speaker: You
    # show: viktor neutral center
    Balanced. Specific. Fine. # speaker: Viktor
    He writes one word on a sticky note. You can't read it upside down.
    ~ gain("leadership", 1)
    ~ rep("leadership_rep", 2)
* [Only praise her. Peers shouldn't rate each other for the boss. #icon: work]
    ~ last_pick = "praise"
    ~ k_rated_dana = "praised"
    She's excellent. And I'd rather not rank colleagues behind their backs - I'd say the same to her face. # speaker: You
    # show: viktor angry center
    I didn't ask for loyalty, I asked for data. Loyalty I can get from a dog. # speaker: Viktor
    ~ rep("leadership_rep", -3)
    ~ rel("dana", 1)
* [Hint that Dana struggles with people. It's true enough, and it helps you. #icon: work]
    ~ last_pick = "undercut"
    ~ k_rated_dana = "undercut"
    She's sharp. Maybe not ready to lead people yet. # speaker: You
    # show: viktor pleased center
    Useful. Thank you. # speaker: Viktor
    You leave the office with a strange taste in your mouth, like you bit a coin.
    ~ rep("leadership_rep", 3)
    ~ motivate(-5)
-
# hide: all
# bg: openspace_day
# show: dana neutral center
Back at your desk, Dana is waiting. She doesn't ask what Viktor wanted. She asks if you want lunch.
{last_pick == "undercut": You say yes. The soup tastes of nothing.}
{last_pick == "fair": You say yes. She talks about her dog and laughs, and you realise how rarely she does that at work.}
{last_pick == "praise": You say yes. Halfway through she says: "Viktor asked me about you too. I said you're good. I hope that was okay."}
# hide: all
{
- last_pick == "fair":
    Feedback you'd repeat to her face is feedback. Everything else is gossip with a job title. # speaker: Lev #lev
- last_pick == "praise":
    Loyalty is a fine thing. But Viktor asked a real question, and you gave him nothing to work with. You can be kind and specific at the same time. # speaker: Lev #lev
- else:
    You told the truth in a way that was useful only to you. Viktor forgets these conversations. The people they're about never do. # speaker: Lev #lev
}
~ end_episode()
-> evening_2

// ------------------------------------------------------------------
// Evening 2 - the night before the decision
// ------------------------------------------------------------------
= evening_2
# bg: openspace_night
Tomorrow Marta will talk to you and Dana about the Live Events lead. The whole floor knows. The whole floor pretends not to.
{
- romance_enabled && rom_dana == 1:
    A message from Dana: "Walk after work? Not about tomorrow. Promise."
- romance_enabled && rom_ollie >= 1 && helped_ollie:
    A message from Ollie: "Dinner I owe you. Tonight? You choose the place, I choose nothing."
- romance_enabled && rom_teo >= 1:
    A message from Teo: "Rooftop of my building, 8pm, terrible wine, excellent view. No slides allowed."
- went_to_quiz:
    The team chat is planning another quiz night. Someone made a poll. "Off By One" is winning the name vote again.
}
{helped_sam: And one more from Sam: "Ollie says the dupe fix works. Thank you. Really."}
# evening
* {romance_enabled && rom_dana == 1} [Walk along the river with Dana. #icon: romance #romance #cost: energy 5]
    ~ spend_energy(5)
    ~ motivate(10)
    # bg: riverside_evening
    # show: dana pleased center
    You walk along the embankment until your feet hurt, then end up at Lev's café after closing. Lev pretends not to see you, leaves the light on and goes home.
    # bg: cafe_lev_night
    # show: dana pleased center
    Whatever happens tomorrow - I don't want this to be weird. # speaker: Dana
    Then let's not make it weird. # speaker: You
    She kisses you, quickly, like she's checking if it's allowed. Then she laughs and orders two teas from a man who has already gone home.
    ~ rom_dana = 2
    ~ rel("dana", 1)
* {romance_enabled && rom_ollie >= 1 && helped_ollie} [Dinner with Ollie. #icon: romance #romance #cost: energy 5]
    ~ spend_energy(5)
    ~ motivate(10)
    # bg: bistro_evening
    # show: ollie pleased center
    Ollie found a tiny bistro two streets from the studio, with candles and rain on the window. He talks less than usual and listens more, and keeps forgetting to eat.
    Late, at your door, neither of you says goodnight.
    Come in for a drink? # speaker: You
    You open the wine you were saving for a special occasion. Apparently this is one. Two glasses, the playlist he pretends not to like, his hand finding yours on the sofa.
    He kisses you, slowly this time, like there's nowhere else to be.
    Somewhere around midnight the lamp goes off. The rest of the night stays yours.
    ~ rom_ollie = rom_ollie + 1
    ~ rel("ollie", 1)
    ~ rest(10)
* {romance_enabled && rom_teo >= 1} [Terrible wine on Teo's rooftop. #icon: romance #romance #cost: energy 5]
    ~ spend_energy(5)
    ~ motivate(10)
    # bg: rooftop_night
    # show: teo pleased center
    At nine the scheduled outage reaches the next district. Its windows go dark one block at a time, and above it the stars come out like someone switched them on.
    Teo stops talking for once. Then he kisses you, and it's the least performed thing he has ever done.
    ~ rom_teo = rom_teo + 1
    ~ rel("teo", 1)
* [Prepare for tomorrow: what you've done and what you'd do as lead. #icon: study #cost: energy 10]
    ~ spend_energy(10)
    ~ strain(3)
    ~ gain("organisation", 1)
    ~ gain("leadership", 1)
    # bg: home_blackout
    One page. Three wins, two mistakes, one plan for the first month. You read it out loud to the fridge. The fridge seems convinced.
* [Rest. Whatever happens, happens. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # bg: home_blackout
    You cook a real dinner, call your mother, and are asleep before midnight.
-
# hide: all
-> ep_1_8

// ------------------------------------------------------------------
// 1.8 "Decide between yourselves" - career
// ------------------------------------------------------------------
= ep_1_8
~ episode = "1.8"
# bg: marta_office
# show: marta neutral center
# show: dana worried left
Marta closes the door of the glass box. The fake plant watches.
There's one lead role on the new Live Events team. Four people, a quarter of the roadmap, and Viktor watching every number. # speaker: Marta
You're both good. Different good. I'd rather you two decide between yourselves. I'll be back in fifteen minutes. # speaker: Marta
# hide: marta
She leaves. Dana looks at the door, then at you.
{k_rated_dana == "undercut": Dana's jaw is tight. Someone has told her about your talk with Viktor. In this office, someone always does.}
{rom_dana >= 2:
    {k_rated_dana == "undercut":
        Last night hangs between you too, and now it only makes this worse.
    - else:
        Last night still hangs between you - warm, and a little awkward in a meeting room.
    }
}
So. How do you want to do this? # speaker: Dana
* [Propose clear criteria together and ask Marta to make the final call. #icon: work]
    ~ last_pick = "criteria"
    ~ k_dana_promotion_fair = true
    Let's not fight in a closed room. We each write down what the team needs in the first three months, and how we'd do it. Marta decides. # speaker: You
    # show: dana neutral left
    ...Fine. That's fair. Annoyingly fair. # speaker: Dana
    You both write for ten minutes in silence. When Marta comes back, there are two pages on the table.
    # show: marta neutral center
    {
    - leadership >= 3 || k_owned_the_bug:
        ~ k_lead_live_events = "you"
        Marta reads both twice.
        You. Dana, I want you on the hardest problems, not the calendar. # speaker: Marta
        Dana shakes your hand. She means it - mostly.
    - else:
        ~ k_lead_live_events = "dana"
        Marta reads both twice.
        Dana. {player_name}, your plan has better questions. Hers has more answers. Next time. # speaker: Marta
        It stings. But the process was clean, and you were part of it.
        ~ rel("dana", 1)
    }
    ~ rel("marta", 2)
    ~ gain("leadership", 1)
* [Step back for Dana - she's been here longer and wants it more. #icon: work]
    ~ last_pick = "step_back"
    ~ k_dana_promotion_fair = true
    ~ k_lead_live_events = "dana"
    Take it. You've earned it, and I'd rather learn the job before I do it. # speaker: You
    # show: dana pleased left
    You're sure? Like, really sure? # speaker: Dana
    I'm sure. Just don't make me regret it. # speaker: You
    # show: marta worried center
    When Marta comes back she looks at you a little longer than at Dana. Did you choose, or did you give up? You're not entirely sure yourself.
    ~ rel("dana", 2)
    ~ gain("empathy", 1)
    ~ motivate(-5)
* [Make your case for yourself, with your wins on the table. #icon: work]
    ~ last_pick = "pitch"
    ~ k_lead_live_events = "you"
    I want it. Here's what I've done in two months and what I'd do with the team in the next three. # speaker: You
    {
    - k_rated_dana == "undercut":
        # show: dana angry left
        And what you told Viktor about me. That was part of your case too, right? # speaker: Dana
        You get the role. You lose something that will be much harder to get back.
        ~ rel("dana", -3)
        ~ rep("team", -5)
        {rom_dana > 0:
            ~ rom_dana = -1
        }
    - else:
        # show: dana neutral left
        Good pitch. I'd have made the same one. Congratulations - I'll be watching. Closely. # speaker: Dana
        ~ rel("dana", -1)
    }
    ~ gain("leadership", 1)
-
{rom_dana >= 2 && k_rated_dana != "undercut":
    Later, Dana catches you in the corridor and squeezes your hand.
    Dinner on Friday. Whoever leads, you're paying. # speaker: Dana
}
# hide: all
{
- last_pick == "criteria":
    Ten minutes of writing, and nobody had to shout. Whichever way it went, Dana will remember it was clean. # speaker: Lev #lev
- last_pick == "step_back":
    Generous. Or scared. You're the only one who knows, so I won't guess. But answer it for yourself. # speaker: Lev #lev
- else:
    {k_rated_dana == "undercut":
        You won the role in that room. You lost Dana a week ago in Viktor's office. You just didn't know it yet. # speaker: Lev #lev
    - else:
        You wanted it and you said so, in front of her. Good. Half my old team never told me what they wanted until the day they quit. # speaker: Lev #lev
    }
}
~ end_episode()
-> track_choice

// ------------------------------------------------------------------
// Track choice
// ------------------------------------------------------------------
= track_choice
# bg: openspace_day
The same week, two offers.
# show: marta neutral center
{k_lead_live_events == "you":
    Live Events is yours. It means people, plans and fewer hours in SQL. You'll hate the calendar and love the moment the team ships something you couldn't have built alone. # speaker: Marta
- else:
    Dana leads Live Events. I want you as her deputy - and in a year, your own team. You're better with people than you think. # speaker: Marta
}
# hide: marta
# bg: studio_kitchen
# show: ollie neutral center
{rel_ollie < 0:
    Then Ollie, at the coffee machine, not quite looking at you.
    Viktor asked me to find someone for the platform team. Your name came up. Not from me. Fewer meetings, harder problems, better coffee. # speaker: Ollie
- else:
    Then Ollie, at the coffee machine, like it's an afterthought and very obviously isn't.
    Come to the platform team. We need someone who understands data AND the engine. Fewer meetings, harder problems, better coffee. # speaker: Ollie
}
{helped_ollie && technical >= 4: You saved my pipeline. You're already one of us, you just haven't moved your desk. # speaker: Ollie}
# hide: ollie
-> track_decide

= track_decide
# hide: all
# bg: studio_kitchen
Two paths. Both real. Neither is a mistake.
{leadership >= 3: You notice you liked the room in Marta's office more than you expected.}
{technical >= 4: You notice you liked digging through logs more than you expected.}
* [Management: lead people, plans and decisions. #icon: work]
    ~ track = "management"
    {k_lead_live_events == "you":
        ~ role = "Team Lead, Live Events"
    - else:
        ~ role = "Deputy Lead, Live Events"
    }
    # show: marta pleased center
    Good. Your first problem starts on Monday. It's called "people". # speaker: Marta
    ~ rel("marta", 1)
* [Engineering: go deep into data and the game's technology. #icon: study]
    ~ track = "engineering"
    ~ role = "Data Engineer, Platform"
    # show: ollie pleased center
    Bring a mug. The servers don't sleep, so neither do we. Kidding. Mostly. # speaker: Ollie
    {rom_ollie >= 2: He squeezes your shoulder on the way out, a second longer than a colleague would.}
    ~ rel("ollie", 1)
* [Ask Lev first. #last #icon: social]
    # hide: all
    # bg: cafe_lev
    # show: lev neutral center
    Lev listens to both offers without interrupting, then pours two coffees.
    The question isn't which job is better. It's which problems you want to wake up with. People problems, or system problems? # speaker: Lev #lev
    Both pay. Both burn you out if you do them for the wrong reason. # speaker: Lev #lev
    -> track_decide
-
# hide: all
-> chapter1_end

= chapter1_end
# bg: cafe_lev
# show: lev neutral center
Two months. You come to Lev's café on a Friday evening with a new title on your badge.
So. What did you learn about Kettlefish? # speaker: Lev
{
- k_clarified_brief && k_estimates_honest:
    You ask what a task is for, and you give ranges, not wishes. That's rarer than talent. # speaker: Lev #lev
- k_estimates_honest:
    Your estimates are honest. Now learn to ask what the work is for before you start it. # speaker: Lev #lev
- k_clarified_brief:
    You ask good questions. Now learn to give answers people can plan around: ranges, assumptions, early updates. # speaker: Lev #lev
- else:
    You've kept busy. Next chapter, try working on the right thing first. # speaker: Lev #lev
}
{
- k_rated_dana == "undercut":
    # show: lev worried center
    And Dana. You won a point with Viktor and paid for it with trust. Points expire. That bill doesn't. # speaker: Lev #lev
- k_dana_promotion_fair:
    # show: lev pleased center
    You let a fair process decide instead of a fight. That will matter more in the next chapter than you think. # speaker: Lev #lev
}
{k_told_helen_truth: The publisher knows you won't dress up a design doc as a feature. That's worth more than one good call. # speaker: Lev #lev}
{
- burnout >= 50:
    # show: lev worried center
    You're running on fumes, and you've stopped noticing. That's the dangerous part. Before the next chapter: a real week off, not a weekend with a laptop. # speaker: Lev #lev
- burnout >= 20:
    You look tired. Burnout doesn't arrive - it accumulates. Take a real weekend before the next chapter. # speaker: Lev #lev
}
{went_to_meetup: And keep going to those meetups. The boy with the captain hat is your real boss. # speaker: Lev #lev}
Two months ago I asked who in that office you trust. Don't answer. Just notice who you'd call first if Driftline went down tonight. # speaker: Lev #lev
# show: lev pleased center
To the next chapter, {track == "engineering": engineer|{k_lead_live_events == "you": team lead|deputy lead}}. # speaker: Lev
# hide: all
# chapter_end: 1
Your first quarter at Kettlefish is in the books.
-> chapter2
