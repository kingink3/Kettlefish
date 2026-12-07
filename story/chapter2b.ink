// Chapter 2 - The First Team, part B: episodes 2.5-2.9, the second evening, the chapter end.

=== chapter2b ===
-> ep_2_5

= ep_2_5
~ episode = "2.5"
{k_patch != "weekend":
    The weekend passes without a single message from work.
    ~ rest(20)
    ~ recover(5)
}
# bg: openspace_day
# hide: all
Monday all-hands, first week of the Regatta. The whole studio in the open space, Viktor at the screen with a clicker.
# show: viktor angry center
He clicks to a slide with the Regatta numbers. Your numbers.
{
- k_patch == "ship" or k_patch == "weekend":
    Eight thousand upvotes on "the game is stealing lanterns". That's our event this week. # speaker: Viktor
- k_patch == "delay":
    A week late, and a leaderboard full of cheaters while we waited. That's our event this week. # speaker: Viktor
- else:
    Engagement eleven percent below forecast because the marketing push moved. That's our event this week. # speaker: Viktor
}
{
- eng_role():
    And the pipeline under it is the platform team's. Who in that corner wants to explain? # speaker: Viktor
- else:
    This is what happens when we hand events to people who have never run one. # speaker: Viktor
}
A hundred and forty people turn to look at you. Sam stares at his shoes. {deputy_role(): Dana looks at you, then at Viktor, and says nothing.}
* [Answer in one calm sentence with one fact, and offer the details after. #icon: work]
    ~ last_pick = "calm"
    ~ k_allhands = "calm"
    {
    - k_patch == "split":
        The forecast assumed the streamers on Monday. We moved them to keep a broken screen away from players. The numbers for the rest of the week are on track - I'll send them today. # speaker: You
    - k_patch == "delay":
        We delayed to avoid shipping a known bug and held back anti-cheat with it. That second part was my mistake. The fix for the leaderboard ships Wednesday. # speaker: You
    - else:
        The rewards are correct, the screen shows them wrong for four percent of players. The fix is in certification. I'll post an update to players today. # speaker: You
    }
    # show: viktor neutral center
    Viktor looks at you for a long moment, then clicks to the next slide.
    Later three people from other teams write to you: "good answer".
    ~ gain("communication", 1)
    ~ rep("team", 3)
    ~ rel("viktor", 1)
* [Say nothing now. Ask him for fifteen minutes after the all-hands. #icon: work]
    ~ last_pick = "offline"
    ~ k_allhands = "offline"
    Let's go through it after this. Fifteen minutes. # speaker: You
    # show: viktor angry center
    Viktor shrugs and moves on. In his office he is almost reasonable. In the open space, the version that people remember is the one where you said nothing.
    ~ rel("viktor", 1)
    ~ rep("team", -2)
    ~ gain("organisation", 1)
* [Push back, here and now: the slide is unfair. #icon: work]
    ~ last_pick = "push"
    ~ k_allhands = "push"
    With respect, the slide leaves out why. If we're going to judge the event, let's judge it with the context. # speaker: You
    # show: viktor angry center
    Context is what people ask for when the numbers are bad. # speaker: Viktor
    The room goes very quiet. Your team loves you for it. Viktor doesn't.
    ~ rep("team", 5)
    ~ rep("leadership_rep", -5)
    ~ rel("viktor", -2)
-
# hide: all
# show: lev neutral center
{
- last_pick == "calm":
    In public, one fact beats ten arguments. You gave the room something to remember that wasn't your face going red. # speaker: Lev #lev
- last_pick == "offline":
    Taking it offline is wise with Viktor and costly with your team. They needed to see you stand there. Next time: one sentence now, details later. # speaker: Lev #lev
- else:
    You defended your team in front of everyone. That's worth something. You also made Viktor lose in front of everyone - that's a debt, and he'll collect. # speaker: Lev #lev
}
~ end_episode()
-> ep_2_6

= ep_2_6
~ episode = "2.6"
# bg: viktor_office
# show: viktor angry center
Viktor's office, 16:10. The publisher wants a written explanation of the Regatta problems by five.
{
- bug_shipped:
    Helen asked one question: who shipped a broken screen into a paid campaign. I need a name in this email. # speaker: Viktor
- reward_bug:
    The last-day rewards double-paid, and then the leaderboard lost lanterns. Helen wants to know who. I need a name in this email. # speaker: Viktor
- else:
    The campaign moved and the numbers missed. Helen wants to know whose decision it was. I need a name in this email. # speaker: Viktor
}
# show: dana worried left
# show: ollie worried right
Dana and Ollie are already here. Each of them is very carefully not looking at the other.
The easy name is Kostya. He's a contractor, the reward tool was his, and he isn't in the room.
~ check_used = false
* [Persuade Viktor that a name won't fix anything - show him the process fix instead. #check: communication 4 #cost: energy 10 #icon: work]
    ~ check_used = true
    ~ last_pick = "persuade"
    ~ spend_energy(10)
    {check_result:
        ~ k_culprit = "process"
        A name tells Helen who to blame. A fix tells her it won't happen again. Here's what changed: one owner per release, a flag check before every campaign, and the reward table under tests. # speaker: You
        # show: viktor neutral center
        Viktor reads the three lines twice. Then he deletes "Responsible:" from his draft.
        Write it so Helen can forward it to her VP. You have forty minutes. # speaker: Viktor
        ~ rel("viktor", 1)
        ~ rel("dana", 1)
        ~ rel("ollie", 1)
        ~ rep("team", 5)
        ~ rep("publisher", 3)
        ~ gain("communication", 1)
    - else:
        ~ k_culprit = "kostya"
        You start on process. Viktor stops you after one sentence.
        I asked for a name, not a seminar. # speaker: Viktor
        He types "Kostya Bondar, contractor" himself and sends it while you're still talking. Then he looks at you like you wasted his afternoon.
        ~ strain(5)
        ~ rel("viktor", -2)
        ~ rel("kostya", -2)
        ~ rep("team", -3)
    }
* [Put your own name in. It was your event, your call. #icon: work]
    ~ last_pick = "self"
    ~ k_culprit = "self"
    Write mine. I signed off the plan. What went wrong is mine to fix. # speaker: You
    # show: viktor neutral center
    Viktor raises an eyebrow, types your name and adds: "fix plan attached".
    # show: dana pleased left
    # show: ollie pleased right
    In the corridor Dana and Ollie, for once, say the same thing at the same time: "thanks".
    ~ rel("dana", 1)
    ~ rel("ollie", 1)
    ~ rep("team", 5)
    ~ rep("leadership_rep", -3)
    ~ gain("leadership", 1)
* [Give him Kostya's name. It's true enough, and he's a contractor. #icon: work]
    ~ last_pick = "kostya"
    ~ k_culprit = "kostya"
    It was the reward tool. Kostya built it. # speaker: You
    Viktor types the name and sends the email. It takes eleven seconds.
    # show: dana neutral left
    # show: ollie neutral right
    Dana and Ollie leave without looking at each other or at you. By evening the whole studio knows whose name went to the publisher.
    ~ rel("kostya", -3)
    ~ rep("team", -5)
    ~ rep("leadership_rep", 2)
-
# hide: all
# show: lev neutral center
{
- k_culprit == "process" && last_pick == "persuade":
    You won that one, and part of it was luck. The decision was right before you knew it would work: offering a fix instead of a scapegoat. # speaker: Lev #lev
- k_culprit == "self":
    You took the hit for the team. They'll follow you because of it. Do it once in a while, not every time - or they'll stop owning anything. # speaker: Lev #lev
- last_pick == "persuade":
    The bet was right, the roll wasn't. Judge the decision, not the dice. But next time, lead with the fix in one line - Viktor stops listening at sentence two. # speaker: Lev #lev
- else:
    The contractor wasn't in the room, so the name was free. Names that are free for you are expensive for the team that watched you give it. # speaker: Lev #lev
}
~ end_episode()
-> ep_2_7

= ep_2_7
~ episode = "2.7"
# bg: meeting_room
# show: dana angry left
# show: ollie angry right
Wednesday stand-up. It lasts four minutes before it turns into a fight.
The pipeline counted lanterns wrong and we took the hit in front of the whole studio. # speaker: Dana
The spec said "count lanterns". It didn't say which ones, because nobody on your side knew. # speaker: Ollie
{k_culprit == "kostya": And now the one person who can't defend himself has his name in Helen's inbox. Great process. # speaker: Ollie}
Sam looks at you. So does Kostya, from the video call. Everyone is waiting for you to do something.
* [Stop the stand-up. Take Dana and Ollie to a room together, right after. #icon: social]
    ~ last_pick = "mediate"
    ~ k_standup = "mediate"
    In the small room you ask each of them one question: what do you need from the other one by Friday?
    # show: dana neutral left
    # show: ollie neutral right
    Dana needs one person on platform to answer data questions in a day, not a week. Ollie needs specs with examples. They agree before they notice they agreed.
    ~ rel("dana", 1)
    ~ rel("ollie", 1)
    ~ gain("leadership", 1)
    ~ spend_energy(5)
* [Decide on the spot: one owner for the lantern count, today. #icon: work]
    ~ last_pick = "rule"
    ~ k_standup = "rule"
    {
    - eng_role():
        The count is platform's. Mine. Specs go through me, questions too. # speaker: You
    - else:
        The count is ours. Specs come from us, with examples, and platform implements what we write. # speaker: You
    }
    The argument stops because it has nowhere to go. Neither of them is happy. The work moves.
    ~ gain("organisation", 1)
    ~ rep("team", 2)
* [Let them argue it out. Adults sort things out themselves. #icon: rest]
    ~ last_pick = "ignore"
    ~ k_standup = "ignore"
    They argue for twenty minutes. The other six people leave one by one. Dana and Ollie stop talking to each other for a week, and the reward fix waits for both of them.
    ~ rel("dana", -1)
    ~ rel("ollie", -1)
    ~ rep("team", -3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "mediate":
    Conflicts in public are performances. You took it off the stage and asked for needs, not for blame. That's the whole trick. # speaker: Lev #lev
- last_pick == "rule":
    A clear owner ends the argument. It doesn't end the grudge. Check on both of them next week. # speaker: Lev #lev
- else:
    Grown-ups sort things out, yes - when someone gives them a room and a question. A fight at stand-up is the team asking you for exactly that. # speaker: Lev #lev
}
~ end_episode()
-> ep_2_8

= ep_2_8
~ episode = "2.8"
# bg: marta_office
# show: marta worried center
Friday, 15:00. Marta closes the door.
Kostya's contract renews on Monday. The reward tool is three weeks late, and every week it's "almost done". # speaker: Marta
{
- lead_role():
    It's your team. Your call. I'll back it either way. # speaker: Marta
- deputy_role():
    Dana makes the call, but she asked what you think. She trusts your read on people more than she admits. # speaker: Marta
- else:
    He builds half his tools on your pipeline. Ollie and Dana both asked for your opinion before they decide. # speaker: Marta
}
{k_culprit == "kostya": And his name is already in Helen's inbox. Whatever you decide, he'll think it's about that.}
You think of Kostya: the coffee for everyone, the stickers, the brilliant first ninety percent of everything.
* [End the contract - honestly, kindly, with a reference for what he does well. #icon: work]
    ~ last_pick = "let_go"
    ~ k_kostya = "let_go"
    # bg: meeting_room
    # hide: all
    # show: kostya worried center
    You tell him yourself, in a small room, with the facts and without a speech.
    ... Yeah. I knew. I kept thinking the next week would be the week. # speaker: Kostya
    You write him a reference for event design, which he is truly good at, and leave the tooling out of it. He shakes your hand on the way out.
    ~ rel("kostya", 1)
    ~ rep("team", 2)
    ~ gain("leadership", 1)
    ~ strain(3)
* [Give him two weeks with three goals in writing, and check on day five. #icon: work]
    ~ last_pick = "goals"
    ~ k_kostya = "goals"
    # bg: meeting_room
    # hide: all
    # show: kostya pleased center
    Three goals, one page, signed by both of you. On day five two are done. On day ten the third is done too, badly, but done.
    Two weeks. Nobody ever gave me a page before. Just "how's it going". # speaker: Kostya
    ~ rel("kostya", 2)
    ~ gain("organisation", 1)
    ~ spend_energy(10)
* [Extend the contract. The team likes him, and the next event needs a designer. #icon: social]
    ~ last_pick = "extend"
    ~ k_kostya = "extend"
    # bg: meeting_room
    # hide: all
    Kostya hugs you. The team cheers in the chat.
    A month later the reward tool is still almost done, and the next event's plan has a new line: "manual reward fix at midnight - owner: you".
    ~ rel("kostya", 1)
    ~ rep("team", 2)
    ~ rep("leadership_rep", -3)
    ~ strain(5)
-
# show: lev neutral center
{
- last_pick == "let_go":
    You told him the truth while it could still help him. The kindest thing in a hard conversation is not to make it longer. # speaker: Lev #lev
- last_pick == "goals":
    Most people who fail never got a page with three goals on it. You gave him a fair chance and a clear end. Either answer is now his. # speaker: Lev #lev
- else:
    You chose being liked this month over being trusted next month. The midnight fix has your name on it now. # speaker: Lev #lev
}
~ end_episode()
-> evening_2b

= evening_2b
{burnout >= 80:
    -> burnout_event_2
}
# bg: openspace_night
# hide: all
# evening
Friday evening. The Regatta ends on Sunday. Marta wants everyone's self-review on Monday morning.
{
- romance_enabled && rom_dana >= 1:
    Dana: "Riverside walk? I need air that doesn't smell of meeting rooms."
- romance_enabled && rom_ollie >= 1:
    Ollie: "Lev's café is quiet tonight. Chess? I'll let you win once."
- romance_enabled && rom_teo >= 1:
    Teo: "Rooftop. Blankets. A bottle I was saving for a good week. This wasn't one, so let's drink it anyway."
}
* {romance_enabled && rom_dana >= 1} [Walk the riverside with Dana. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: riverside_evening
    # show: dana pleased center outfit=weekend pose=romance
    {k_rated_dana == "undercut": She's quieter than usual. Halfway along the river she says she knows what you told Viktor about her, months ago, and that she decided to stay anyway. Once.}
    You walk until the bridge lights come on. She tells you this was the worst month of her career and the best one of the year, and that those are different things.
    ~ rel("dana", 1)
    ~ rom_dana = MIN(rom_dana + 1, 3)
    ~ motivate(10)
    ~ recover(5)
* {romance_enabled && rom_ollie >= 1} [Chess with Ollie at Lev's café. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: cafe_lev_night
    # show: ollie pleased center outfit=weekend pose=romance
    He does let you win once. Then he loses the second game honestly and is outraged about it for ten minutes.
    Lev brings two teas you didn't order and goes to the back with an expression of a man who has seen this before.
    ~ rel("ollie", 1)
    ~ rom_ollie = MIN(rom_ollie + 1, 3)
    ~ motivate(10)
    ~ recover(5)
* {romance_enabled && rom_teo >= 1} [The rooftop with Teo. #icon: romance #cost: energy 5]
    ~ spend_energy(5)
    # bg: rooftop_night
    # show: teo pleased center outfit=winter pose=romance
    It's cold. The blankets help. The bottle helps more. At nine the outage reaches the next district and the stars come out over Podil.
    I didn't post this. Any of this. That's how you know it's real. # speaker: Teo
    ~ rel("teo", 1)
    ~ rom_teo = MIN(rom_teo + 1, 3)
    ~ motivate(10)
    ~ recover(5)
* [Write the self-review tonight, carefully. #icon: work #cost: energy 10]
    ~ spend_energy(10)
    ~ strain(3)
    ~ gain("organisation", 1)
    # bg: home_blackout
    You write it twice. The second version has fewer adjectives and more numbers.
    ~ prepared_review = true
* [Lev's café, a chess game and no work talk. #icon: social]
    ~ recover(5)
    ~ rest(10)
    # bg: cafe_lev_night
    # show: lev pleased center
    Lev beats you in nineteen moves and refuses to discuss the studio.
    You want my review? Here: you look like someone who has been carrying a team. Put it down for one evening. # speaker: Lev
    ~ rel("lev", 1)
* [Sleep. Just sleep. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # bg: home_blackout
    You're asleep before the outage starts.
-
-> ep_2_9

= burnout_event_2
# bg: home_blackout
# hide: all
On Friday afternoon your hands start shaking over the keyboard. By evening you have a fever, and on Saturday you can't get out of bed.
Marta calls on Saturday. She doesn't ask about the Regatta.
# show: marta worried center
You're off until Monday, and on Monday you leave at five. That's not a suggestion. The team will survive a weekend without you - it's the one thing I'm sure about. # speaker: Marta
# hide: all
~ burned_out_ch2 = true
~ energy = 40
~ recover(25)
~ rep("team", -3)
-> ep_2_9

= ep_2_9
~ episode = "2.9"
# bg: marta_office
# hide: all
# show: marta neutral center
Monday. The Regatta is over. Marta has a spreadsheet open with one column for each person.
Bonuses this quarter depend on self-reviews. Rate your own part in the Regatta from one to five, and the team's. Then tell me why. # speaker: Marta
{prepared_review: Your review is already written. Fewer adjectives, more numbers.}
* [Three for yourself, four for the team - with the specific mistakes and the specific wins. #icon: work]
    ~ last_pick = "honest"
    ~ k_self_review = "honest"
    You walk her through it: what you decided, what it cost, what you'd do differently. {k_patch == "split": The flag decision was right. The forecast was mine and it was wrong.}
    # show: marta pleased center
    Most people give themselves a five and explain it for ten minutes. You gave yourself a three and explained it in two. # speaker: Marta
    ~ rel("marta", 2)
    ~ rep("leadership_rep", 3)
    ~ gain("communication", 1)
* [Five for yourself. Everyone inflates - a three just costs you money. #icon: work]
    ~ last_pick = "inflate"
    ~ k_self_review = "inflate"
    # show: marta worried center
    Marta reads your five, then the all-hands slide, then your five again.
    Interesting. Viktor gave the event a two. I'll need to put these next to each other. # speaker: Marta
    ~ rel("marta", -2)
    ~ rep("leadership_rep", -3)
* [Two for yourself, five for the team. They did the work. #icon: social]
    ~ last_pick = "team_first"
    ~ k_self_review = "team_first"
    # show: marta neutral center
    Generous. Also wrong. You made the calls - including the good ones. If you rate yourself a two, I have to believe the calls were bad. # speaker: Marta
    She changes your two to a three herself and leaves the team's five.
    ~ rel("marta", 1)
    ~ rep("team", 3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "honest":
    A self-review is not a negotiation, it's a calibration. Marta now knows your threes are real threes. That's worth more than the bonus. # speaker: Lev #lev
- last_pick == "inflate":
    Everyone inflates, so the one who doesn't stands out. You chose to blend in, next to a slide that says two. # speaker: Lev #lev
- else:
    Modesty that hides your decisions isn't modesty. A manager owns the calls, good and bad. # speaker: Lev #lev
}
~ end_episode()
-> chapter2_end

= chapter2_end
# bg: cafe_lev_night
# show: lev neutral center
December. The first snow melts on Lev's window before it can decide to stay.
So. Your first team. What did it teach you? # speaker: Lev
{k_ch2_start == "listen" or k_ch2_start == "dig": You started by finding what nobody wrote down. Keep doing that. Every team runs on a few midnight fixes. # speaker: Lev #lev}
{k_ch2_start == "plan": You started with a plan nobody argued with. In the next team, make them argue in week one. # speaker: Lev #lev}
{k_patch == "split": You used the off switch instead of heroics. That's rarer than you think. # speaker: Lev #lev}
{k_culprit == "kostya": And Kostya. A name sent to a publisher doesn't come back. Remember the eleven seconds it took. # speaker: Lev #lev}
{k_culprit == "self": You put your own name in Viktor's email. Your team saw it. They'll remember it longer than Viktor will. # speaker: Lev #lev}
{k_sam_asleep == "talked": Sam came to you early with the next bug. That's what a team looks like from the inside. # speaker: Lev #lev}
{k_sam_asleep == "ignored": Watch Sam. People who hide problems hide the big ones too. # speaker: Lev #lev}
{burned_out_ch2: You found your limit the hard way. Most people find it once. Some never stop finding it. # speaker: Lev #lev}
{
- burnout >= 50:
    # show: lev worried center
    And you. You're running on fumes and calling it commitment. Before the next chapter, take a real week off. # speaker: Lev #lev
- burnout >= 20:
    You look tired. The team copies what you do, including the late nights. # speaker: Lev #lev
}
{
- romance_enabled && rom_dana >= 2:
    I saw you and Dana by the river. Don't look like that - the whole of Podil saw you. # speaker: Lev
- romance_enabled && rom_ollie >= 2:
    Ollie came by yesterday and asked me if you like chess or just like beating him. I said both. # speaker: Lev
- romance_enabled && rom_teo >= 2:
    Teo was here this morning, very quiet for Teo. I think that's your doing. # speaker: Lev
}
# show: lev pleased center
To the second chapter, then. And to the next one, where the problems are bigger and the people are the same. # speaker: Lev
# hide: all
# chapter_end: 2
Your first team has survived its first event. So have you.
# title: Chapter 3 - coming soon
Thank you for playing the first two chapters of Kettlefish.
-> END
