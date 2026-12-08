// Chapter 4 - Head of Delivery, part A: the promotion, episodes 4.1-4.4 and the evening.
// Management track: you are Head of Delivery over four teams; Dana and Ollie are leads.
// Engineering track: you are Head of Data (Sam, Ira and two analysts); Ollie leads Platform, Dana leads Live Events.

=== chapter4 ===
~ chapter = 4
# title: Chapter 4 - Head of Delivery
April. Deep Water is a month old. The players stayed, the dive tutorial got fixed, and Halvard paid every milestone on time.
# bg: marta_office
# show: marta pleased center outfit=evening pose=wine
Marta is now Studio Director. She opens a bottle of wine at four in the afternoon, which she has never done.
{
- eng_role():
    Data is a mess of five people in three teams. I want one team, and I want you to lead it. Head of Data. Sam, Ira, two analysts from Warsaw. # speaker: Marta
    Ollie leads Platform, Dana leads Live Events. You'll sit with them at Viktor's Monday table. # speaker: Marta
    ~ role = "Head of Data"
- else:
    Four game teams, four leads, one person who makes sure they ship. Head of Delivery. That's you. # speaker: Marta
    Ollie leads Platform. Dana leads Live Events. Two more teams in Warsaw. # speaker: Marta
    ~ role = "Head of Delivery"
    {deputy_role():
        # show: dana worried right
        Dana hears it in the corridor ten minutes later. She was your lead last year. Now you're hers.
        {
        - k_dana_promotion_fair && rel_dana >= 2:
            Fine. You were fair to me when it was the other way round. I'll try to be fair back. # speaker: Dana
        - else:
            Congratulations. I mean it about sixty percent. # speaker: Dana
            ~ rel("dana", -1)
        }
    }
}
{k_cancel == "cx_own": Marta mentions, without looking at you, that Viktor asked for you by name. "He said you were the one who cut your own project. He doesn't forget things like that."}
{romance_enabled && rom_dana >= 2 && not eng_role(): Marta puts her glass down. "And one more thing. Dana reports to you now. HR has a rule. Her reviews and her pay go through me, not you. Don't make it weird." }
~ energy = MAX(energy, 70)
~ recover(10)
# hide: all
-> ep_4_1

// ------------------------------------------------------------------
// 4.1 "My way works" - the process-breaker as a lead
// ------------------------------------------------------------------
= ep_4_1
~ episode = "4.1"
# bg: warroom
# show: viktor angry right
Monday table. Viktor puts four printouts in front of the leads, one per team. Three have sprint plans. One has a single line: "We'll ship when it's right."
Ollie's team. Three dependencies blocked, two teams waiting, and no date for anything. # speaker: Viktor
# show: ollie neutral left
They ship more than anyone. Look at the commits. # speaker: Ollie
Commits are not dates. Delivery needs dates. # speaker: Viktor
{
- eng_role():
    Viktor turns to you after the meeting. "You know him better than any of us. Fix it, or tell me who replaces him."
- else:
    Viktor turns to you after the meeting. "Your four teams. Fix it, or tell me who replaces him."
}
{k_ollie_bonus == "ob_bonus_rule": Ollie still keeps the page with the bonus and the rule on his desk. It's the only process document he respects.}
{cowboy_culture: Since the weekend bonus last winter, half of platform ships the way Ollie does. Fast, alone, and on Sundays.}
* [Ask Ollie to design his own process: any method he likes, as long as other teams get a date and a heads-up. #icon: work]
    ~ last_pick = "own_way"
    ~ k_ollie_way = "ow_design"
    # hide: all
    # show: ollie neutral center
    I don't care how you work. I care that Dana knows when the netcode lands. Write me one page: what you promise others, and when. # speaker: You
    He writes it in an hour. It's a better process than the official one. It's called "Ollie's rules" and has a section titled "Things Viktor is allowed to ask".
    ~ rel("ollie", 1)
    ~ rep("team", 3)
    ~ rep("leadership_rep", 2)
    ~ gain("leadership", 1)
* [Make Ollie principal engineer - no people, no meetings - and find a new lead for platform. #icon: work]
    ~ last_pick = "replace"
    ~ k_ollie_way = "ow_replace"
    # hide: all
    # show: ollie angry center
    You're taking my team because I don't fill in a spreadsheet. # speaker: Ollie
    I'm taking the spreadsheet away from you. The team goes to someone who likes spreadsheets. You get the hardest problems we have. # speaker: You
    He takes a week to answer. Then he says yes, without saying thank you.
    ~ rel("ollie", -2)
    ~ rep("leadership_rep", 4)
    ~ gain("organisation", 1)
* [Defend him to Viktor. The commits speak for themselves. #icon: social]
    ~ last_pick = "defend"
    ~ k_ollie_way = "ow_defend"
    Viktor gives you a month. In a month, Live Events misses its summer date because the netcode landed a week after nobody knew it would.
    ~ rel("ollie", 1)
    ~ rep("leadership_rep", -4)
    ~ rel("dana", -1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "own_way":
    You asked for the result and let him choose the road. Rebels follow their own rules much better than yours. # speaker: Lev #lev
- last_pick == "replace":
    Some people are leaders. Some people are the reason the team exists. Moving him wasn't a punishment, if you can make him believe that. # speaker: Lev #lev
- else:
    Loyalty to a person can be disloyalty to his neighbours. Dana's team paid for Ollie's freedom. # speaker: Lev #lev
}
~ end_episode()
-> ep_4_2

// ------------------------------------------------------------------
// 4.2 "Next sprint, I promise" - a lead who underperforms
// ------------------------------------------------------------------
= ep_4_2
~ episode = "4.2"
# bg: meeting_room
# show: dana worried center
May. Live Events has missed three sprint goals in a row. Every Monday Dana says the same thing in a different way.
Next sprint. I promise. We had sick days, the event tool broke, Warsaw was late. # speaker: Dana
All three are true. None of them explains three sprints. Her team says she takes every hard task herself and finishes them at night.
{
- eng_role():
    Your data team waits for her event specs every sprint. Viktor asks you, as her peer, what you think is going on.
- romance_enabled && rom_dana >= 2:
    Marta handles her review. But you're the one who sees the Monday table every week, and Marta asks you what you see.
- else:
    She's your lead. Her review is in two weeks.
}
{
- k_friend_rules == "favour":
    She remembers you did her a favour once, when you were her lead. She's waiting for another one.
- k_friend_rules == "same":
    She remembers you gave her no special treatment once. She trusts you to do the same now - and she's afraid of it.
}
{k_standup == "ignore": She and Ollie still argue at every stand-up. Nobody stopped it last year, so it became normal.}
* [Have the honest talk: three sprints, the pattern, and a plan together - she delegates two tasks a week, you check in every Friday. #cost: energy 10 #icon: social]
    ~ last_pick = "honest"
    ~ k_dana_sprint = "ds_honest"
    ~ spend_energy(10)
    # show: dana angry center
    So I'm failing. # speaker: Dana
    You're doing everyone's job and nobody's getting yours. That's different. # speaker: You
    # show: dana worried center
    She's quiet for a long time. Then she opens her laptop and starts listing what she'll hand over. The list has nine items.
    In June Live Events hits its sprint goal for the first time since February.
    ~ rel("dana", 1)
    ~ rep("team", 3)
    ~ gain("leadership", 1)
    ~ gain("empathy", 1)
* [Quietly move two of your best people to her team for a month. Problem solved, nobody's hurt. #icon: work]
    ~ last_pick = "cover"
    ~ k_dana_sprint = "ds_cover"
    The sprint goals come back. So does the pattern, as soon as the two people return. Dana never finds out why June went well.
    ~ rep("team", -2)
    ~ rel("dana", 1)
* [Move her back to a senior producer role without a team. Live Events needs a lead who delegates. #icon: work]
    ~ last_pick = "demote"
    ~ k_dana_sprint = "ds_demote"
    # show: dana angry center
    {
    - k_dana_promotion_fair:
        You were the one who made it fair when I was promoted. And now you're the one who takes it back. # speaker: Dana
    - else:
        You always thought I wasn't ready. Now you get to prove it. # speaker: Dana
    }
    The new lead is from Warsaw and very organised. Live Events hits every goal. Dana stops eating lunch with anyone.
    ~ rel("dana", -3)
    ~ rep("leadership_rep", 3)
    ~ rep("team", -2)
-
# hide: all
# show: lev neutral center
{
- last_pick == "honest":
    The hardest conversation is with someone who's working too hard. You didn't call it failure. You called it the wrong job. That's the kind truth. # speaker: Lev #lev
- last_pick == "cover":
    You fixed the sprint and kept the problem. Dana didn't learn anything, because nobody told her anything. # speaker: Lev #lev
- else:
    Sometimes it's the right call. Was it right because of the evidence, or because it was the faster conversation? Only you know. # speaker: Lev #lev
}
~ end_episode()
-> ep_4_3

// ------------------------------------------------------------------
// 4.3 "The loophole" - gaming incentives
// ------------------------------------------------------------------
= ep_4_3
~ episode = "4.3"
# bg: qa_lab
In spring Viktor introduced a quarterly bonus for QA: the more bugs closed, the bigger the bonus.
# show: sam neutral center
{eng_role(): Your data shows it first. Sam brings you the chart.|Sam, who now does QA analytics for all four teams, brings you a chart.}
Bugs closed this quarter: up three hundred percent. Bugs players report: up ten percent. # speaker: Sam
I looked into it. People split one bug into five tickets. Sometimes into twelve. One crash became "crash on Monday", "crash on Tuesday"... # speaker: Sam
{sam_grows: He found it himself, with the three questions. You notice he doesn't wait for you to ask them anymore.}
The QA leads all know. Nobody broke a rule. The rule was "close bugs".
* [Change the bonus: pay for what players stop reporting, not for tickets closed. Nobody is punished for the old rule. #icon: work]
    ~ last_pick = "metric"
    ~ k_loophole = "lh_metric"
    Viktor argues that "players' reports" is harder to count. You show him Sam's query - it counts it fine.
    The next quarter has a third of the tickets and twice as many real fixes. Nobody complains, except about the dashboard colour.
    ~ rep("team", 3)
    ~ rep("players", 3)
    ~ rel("sam", 1)
    ~ gain("business", 1)
* [Recount the bonuses for the quarter without the split tickets, and tell everyone why. #icon: work]
    ~ last_pick = "punish"
    ~ k_loophole = "lh_punish"
    The bonuses drop by half. The QA leads say they did exactly what they were paid to do. They're right, and they're angry.
    Two testers leave by summer. The ticket count is honest again.
    ~ rep("team", -5)
    ~ rep("leadership_rep", 3)
* [Leave it until the next review. It's Viktor's rule, not yours. #icon: rest]
    ~ last_pick = "ignore"
    ~ k_loophole = "lh_ignore"
    By the end of the quarter the bug tracker has forty thousand tickets. Searching it takes three seconds per query. Halvard asks why the "quality trend" doesn't match the reviews.
    ~ rep("players", -3)
    ~ rep("leadership_rep", -3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "metric":
    People don't cheat incentives. They follow them exactly. You fixed the incentive instead of the people. # speaker: Lev #lev
- last_pick == "punish":
    You punished people for reading the rule correctly. They will read the next rule just as carefully - and trust it less. # speaker: Lev #lev
- else:
    A bad measure grows like mould. The longer you wait, the more of the house it owns. # speaker: Lev #lev
}
~ end_episode()
-> ep_4_4

// ------------------------------------------------------------------
// 4.4 "An offer elsewhere" - retention
// ------------------------------------------------------------------
= ep_4_4
~ episode = "4.4"
# bg: phone_booth
# show: sam worried center
June. Sam asks for fifteen minutes and books a phone booth, which nobody does for good news.
A studio in Warsaw offered me a job. Senior analyst. Forty percent more. # speaker: Sam
I don't want to leave. But I can't say no to forty percent without asking. # speaker: Sam
{
- sam_grows && k_installs == "in_teach":
    You remember the Wednesday with the installs chart. He was a tester with a printout. Now he's a senior analyst somebody else wants.
- k_installs == "in_takeover":
    You remember fixing his installs chart yourself. Somebody in Warsaw apparently thinks he can do it alone.
}
{sam_memo_covered: You also remember the forty-one percent memo with your approval under his name. So, probably, does Halvard.}
Kettlefish has a budget for raises once a year, in January.
* [Go to Viktor and fight for an off-cycle raise and the senior title. #cost: energy 15 #icon: work]
    ~ last_pick = "fight"
    ~ k_sam_offer = "so_fight"
    ~ spend_energy(15)
    # hide: all
    # bg: viktor_office
    # show: viktor neutral center
    {
    - leadership_rep >= 55:
        Viktor grumbles for ten minutes about precedent. Then he signs twenty-five percent and the title. "Don't make this a habit."
        Sam stays. He brings you a coffee every Monday for a month, which you have to ask him to stop.
        ~ rel("sam", 2)
        ~ rep("team", 3)
        ~ sam_stays = true
    - else:
        Viktor says no. "If I pay everyone who has an offer, I'll be paying everyone." Sam leaves in July, with a hug and a farewell cake shaped like a bar chart.
        ~ rel("sam", 1)
        ~ rep("team", -2)
    }
* [Tell Sam to take it, with your blessing. He's outgrown what Kettlefish can pay. #icon: social]
    ~ last_pick = "blessing"
    ~ k_sam_offer = "so_blessing"
    # show: sam pleased center
    You're not angry? # speaker: Sam
    I'm proud. That's worse for my schedule, but better for you. # speaker: You
    He leaves in July. In August he sends you a message: "They do the three questions here too. I taught them."
    ~ rel("sam", 2)
    ~ rep("team", -2)
    ~ gain("empathy", 1)
* [Offer the senior title now and the money in January. Titles are free. #icon: work]
    ~ last_pick = "title"
    ~ k_sam_offer = "so_title"
    He takes the title and stays. In September someone shows him what other "senior analysts" earn. He starts answering recruiters again.
    ~ rel("sam", -1)
    ~ sam_stays = true
-
# hide: all
# show: lev neutral center
{
- last_pick == "fight":
    You spent your credit with Viktor on someone else. That's what credit is for. # speaker: Lev #lev
- last_pick == "blessing":
    Letting people go well is part of growing them. The best managers have alumni, not prisoners. # speaker: Lev #lev
- else:
    A title without money is a promise. He will remember the date you promised for. # speaker: Lev #lev
}
~ end_episode()
-> evening_4a

// ------------------------------------------------------------------
// Summer evening
// ------------------------------------------------------------------
= evening_4a
# bg: rooftop_night
# hide: all
# evening
Friday in July. The city is warm and loud, the office is half empty, and you have a free evening for the first time in months.
{
- romance_enabled && rom_dana >= 3:
    Dana: "Rooftop. Wine. I want to talk about something that isn't work. It's about keys."
- romance_enabled && rom_ollie >= 3:
    Ollie: "I found a rooftop with a view of the server district. Romantic, right? Also, I want to ask you something."
- romance_enabled && rom_teo >= 3:
    Teo: "Rooftop party, my friends, you're the plus one. I'll introduce you as 'the reason I post less'."
- else:
    Marta: "Leads' summer drinks on the roof. Attendance optional. Absence noted."
}
* {romance_enabled && rom_dana >= 3} [The rooftop with Dana. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # show: dana pleased center outfit=evening pose=hands_on_hips
    She puts a key on the table between the wine glasses.
    I'm tired of deciding every evening whose flat we sleep in. This is mine. Keep it or don't. # speaker: Dana
    You keep it.
    ~ rel("dana", 1)
    ~ motivate(15)
    ~ moved_in = true
* {romance_enabled && rom_ollie >= 3} [The rooftop with Ollie. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # show: ollie pleased center outfit=evening pose=explaining
    He points at a grey building with blinking lights and explains what's inside, at length. Then he stops.
    My lease ends in September. I could not renew it. If there was somewhere else to put the mugs. # speaker: Ollie
    There is.
    ~ rel("ollie", 1)
    ~ motivate(15)
    ~ moved_in = true
* {romance_enabled && rom_teo >= 3} [The rooftop party with Teo. #icon: romance #cost: energy 10]
    ~ spend_energy(10)
    # show: teo pleased center outfit=evening pose=pitching
    He introduces you exactly as promised. Later, away from everyone, he says he's thinking of leaving Kettlefish one day - "for something smaller, where I can see the players' faces". He asks if that sounds stupid.
    It doesn't. You notice you've been thinking the same.
    ~ rel("teo", 1)
    ~ motivate(15)
    ~ thinking_small = true
* [Leads' drinks on the roof. #icon: social #cost: energy 10]
    ~ spend_energy(10)
    ~ motivate(5)
    # show: marta pleased left outfit=evening pose=wine
    # show: viktor neutral right outfit=evening pose=leaning_in
    Viktor tells a story about his first studio, which went bankrupt in 2009, and laughs at the end. Nobody has heard him laugh before.
    You learned more about him in ten minutes than in a year of Monday tables.
    ~ rel("viktor", 1)
    ~ rep("leadership_rep", 2)
* [An evening course: "Running a studio - finance for creative people". #icon: study #cost: energy 10]
    ~ spend_energy(10)
    ~ gain("business", 1)
    # bg: home_blackout
    Three hours of cash flow, burn rate and publisher deals. You catch yourself calculating what a ten-person studio would cost per month. You write the number down.
    ~ thinking_small = true
* [Stay home. Balcony, book, nothing. #icon: rest]
    ~ rest(25)
    ~ recover(10)
    # bg: home_blackout
    You read a whole novel. It's about a lighthouse keeper. Nobody in it has a sprint.
-
-> chapter4b
