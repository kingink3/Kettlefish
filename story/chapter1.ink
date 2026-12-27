// Chapter 1 - The Analyst, part A: episodes 1.1-1.4, quiz night, the fan meetup weekend.

=== chapter1 ===
~ chapter = 1
# title: Chapter 1 - The Analyst
-> monday_list

= monday_list
# bg: openspace_day
Monday, 8:40. The office is almost empty. You open a blank note and remember Lev: write your list before anyone else writes it for you.
What goes on top?
* [Learn how the game makes money: payments, bundles, refunds. #icon: study]
    ~ monday_focus = "money"
    ~ gain("business", 1)
    You spend the morning in the payments tables. By ten you know where the money comes from, and where it quietly leaks out.
* [Meet everyone on the team for ten minutes and ask what hurts. #icon: social]
    ~ monday_focus = "people"
    ~ rep("team", 3)
    ~ gain("empathy", 1)
    Ten conversations, ten different problems. Three of them are the same problem with different names.
* [Map every dashboard and find the ones nobody trusts. #icon: work]
    ~ monday_focus = "dashboards"
    ~ gain("analytics", 1)
    Out of thirty-one dashboards, nine are broken, six are duplicates and one is called "FINAL_v3_REAL".
-
-> ep_1_1

// ------------------------------------------------------------------
// 1.1 "Polish it by lunch" - expectations
// ------------------------------------------------------------------
= ep_1_1
~ episode = "1.1"
# bg: liveops
# show: marta worried center
Marta stops at your desk without sitting down.
Day 1 retention dropped two points after the fishing update. Can you take a look? Polish it by lunch. # speaker: Marta
And she's gone. It's 10:05.
# show: dana neutral left
It's always cohorts. Split by install date and country, you'll have it in an hour. # speaker: Dana
# show: ollie neutral right
Or check the crash logs first. When retention drops right after a patch, it's usually my fault, not the players'. # speaker: Ollie
"Polish it" could mean a chart in Slack. It could mean a deck for Viktor. You have two hours.
{monday_focus == "dashboards": At least you know where to look. Of the three retention dashboards, two are broken. You trust the third.}
* [Ask Marta who will see it and how deep she needs the answer by lunch. #icon: work]
    ~ last_pick = "clarify"
    ~ k_clarified_brief = true
    # hide: all
    # show: marta pleased center
    You catch her between two meetings.
    Good question. It's for me, to decide if we pause the fishing event. One chart and your best guess. Don't make it pretty. # speaker: Marta
    With the scope that small, you have time for Ollie's crash logs. They show it: the tutorial crashes on cheap Android phones.
    You send one chart at 12:40 and one sentence: "New Android players, tutorial crash, here's the log."
    Pausing the event won't help, then. Ollie, it's yours. Thanks, {player_name}. # speaker: Marta
    ~ rel("marta", 1)
    ~ rel("ollie", 1)
    ~ gain("communication", 1)
    ~ spend_energy(5)
* [Send a rough but honest answer by lunch and say what you haven't checked yet. #icon: work]
    ~ last_pick = "rough"
    # hide: all
    You run Dana's cohort split and send it at noon with three lines: what you know, what you don't, what you'd check next.
    # show: marta neutral center
    Fine. The crash idea is good, check it. And next time ask me what I need it for. I would have told you to skip the cohort split. # speaker: Marta
    ~ gain("analytics", 1)
    ~ spend_energy(10)
* [Skip lunch and build a full deck on every cohort and every platform. #cost: energy 20]
    ~ last_pick = "overdeliver"
    ~ spend_energy(20)
    ~ strain(5)
    # hide: all
    You skip lunch. You deliver twenty-two slides at 13:55. Slide nineteen shows the Android crash.
    # show: marta worried center
    I needed one chart at twelve. I paused the event without you, and the event wasn't the problem. # speaker: Marta
    Slide nineteen. Next time, put slide nineteen first. # speaker: Marta
    ~ rel("marta", -1)
    ~ gain("analytics", 1)
-
# hide: all
{
- last_pick == "clarify":
    Marta gave you no brief and you made one. That's the job. # speaker: Lev #lev
- last_pick == "rough":
    Noon, three lines, and you told her what you hadn't checked. Good. Did you ask what it was for? No? That's where your hour went. # speaker: Lev #lev
- else:
    The best slide you made today was number nineteen. The other twenty-one were for you, not for her. # speaker: Lev #lev
}
~ end_episode()
-> ep_1_2

// ------------------------------------------------------------------
// 1.2 "Give me a date" - estimates
// ------------------------------------------------------------------
= ep_1_2
~ episode = "1.2"
# bg: marta_office
# show: marta neutral center
Marta's office is a glass box with one plant that is either very healthy or very fake.
Viktor wants a churn dashboard for the publisher review. Who leaves, when, and what they bought before they left. # speaker: Marta
He'll ask me for a date in an hour. So I'm asking you now. When? # speaker: Marta
{monday_focus == "money":
    You spent Monday morning in the payments tables. You know where the money leaks. You don't know how much of the data is lying.
- else:
    You have never seen the payments tables up close. They could be clean. They could be a swamp.
}
* [Give a range with your assumptions and promise an update after day one. #icon: work]
    ~ last_pick = "range"
    ~ k_estimates_honest = true
    Four to eight days. Four if the payments data is clean, eight if it isn't. I'll know tomorrow evening. # speaker: You
    # show: marta pleased center
    That I can plan around. Tell me tomorrow, even if the news is bad. Especially if it's bad. # speaker: Marta
    The data is a swamp: refunds stored twice, currencies mixed, a table nobody has touched since launch.
    On day two you tell her: eight days. She tells Viktor: eight days. Nobody is surprised, nobody shouts.
    ~ rel("marta", 1)
    ~ rep("leadership_rep", 3)
    ~ gain("organisation", 1)
* [Say Friday. A confident date looks professional in your second week. #icon: work]
    ~ last_pick = "optimistic"
    Friday. # speaker: You
    # show: marta pleased center
    Great. I'll tell Viktor. # speaker: Marta
    The data is a swamp. On Wednesday you find refunds stored twice. On Thursday night you are still in it, eating crackers over the keyboard.
    ~ spend_energy(20)
    ~ strain(6)
    # show: marta angry center
    On Friday Marta has to tell Viktor the date has moved. She does not enjoy it, and she makes sure you know.
    I can defend a late date. I can't defend a surprise. # speaker: Marta
    ~ rel("marta", -1)
    ~ rep("leadership_rep", -5)
* [Refuse to name any date until you have looked at the data. #icon: work]
    ~ last_pick = "refuse"
    I can't estimate what I haven't seen. # speaker: You
    # show: marta worried center
    Viktor won't accept "I don't know". Nobody above me will. Give me something to work with. # speaker: Marta
    You don't. She gives Viktor a number herself - "next week" - and it's wrong, and it's her name on it.
    ~ rel("marta", -1)
    ~ gain("analytics", 1)
-
# hide: all
{
- last_pick == "range":
    Four to eight. At your age I would have said "Friday" and prayed. Keep telling them what the number hangs on. # speaker: Lev #lev
- last_pick == "optimistic":
    And where did Friday come from? You liked how it sounded, and Marta had to stand in front of Viktor with it. Next time give her a range, and tell her the day it moves. # speaker: Lev #lev
- else:
    "I don't know" is honest, but it leaves your boss alone with the question. Give a range and say what would change it. # speaker: Lev #lev
}
~ end_episode()
-> ep_1_3

// ------------------------------------------------------------------
// 1.3 "Someone should send it to Viktor" - no owner
// ------------------------------------------------------------------
= ep_1_3
~ episode = "1.3"
# bg: openspace_day
# show: dana neutral left
Dana leans over your monitor. She smells of cold air and coffee.
Look. Revenue in the board report is double-counting refunds. The same bug you found in the churn tables. # speaker: Dana
Someone should send it to Viktor before the board meeting on Monday. # speaker: Dana
# show: marta worried right
Marta reads the thread in the team channel, types "good catch", and goes into a meeting.
By lunch the thread has twelve emoji and zero owners.
{monday_focus == "people": On Monday three people described this same problem to you in different words: reports go out and nobody checks them. Now it has a number.}
Ollie stops on his way to the kitchen.
# show: ollie neutral right
Viktor shoots messengers. Either don't be the messenger, or be right. # speaker: Ollie
* [Write to Viktor yourself, with the numbers, and credit Dana for the catch. #icon: work]
    ~ last_pick = "own"
    ~ k_owned_the_bug = true
    ~ viktor_first = "owned"
    # hide: all
    # bg: viktor_office
    # show: viktor angry center
    Viktor Hale's office has a signed poster of a game that sold twenty million copies, and a window that doesn't open.
    Double-counting? In the board report? Who built this? # speaker: Viktor
    Dana found it this morning. The fix is ready; the corrected number is six percent lower. # speaker: You
    # show: viktor neutral center
    Six percent. On Monday I'd have said a number that was six percent wrong to people who own us. # speaker: Viktor
    ...Fine. Send me the corrected slide in an hour. And the name of whoever built the report. # speaker: Viktor
    You send the slide. You don't send the name.
    ~ rel("viktor", 1)
    ~ rep("leadership_rep", 3)
    ~ rel("dana", 1)
    ~ gain("leadership", 1)
* [Encourage Dana to send it herself - she found it, it's her win. #icon: work]
    ~ last_pick = "dana"
    ~ viktor_first = "dana"
    You found it. It should come from you. I'll check the numbers with you. # speaker: You
    # show: dana worried left
    Viktor eats analysts for breakfast. # speaker: Dana
    Then he'll eat both of us. Together we're more filling. # speaker: You
    # show: dana pleased left
    She laughs - you didn't know she could. You go through the numbers twice. She sends it.
    Viktor answers with one word: "Thanks." From Viktor, Ollie says, that's a medal.
    ~ rel("dana", 2)
    ~ gain("empathy", 1)
* [Leave it to Marta. She saw the thread, it's her call. #icon: rest]
    ~ last_pick = "leave"
    ~ viktor_first = "angry"
    # hide: all
    On Monday the board sees the wrong number. On Tuesday Viktor sees the thread.
    # bg: viktor_office
    # show: viktor angry center
    Twelve people knew. Twelve! And nobody thought to tell me? # speaker: Viktor
    His eyes stop on you, the newest face in the room, and stay there a second too long.
    ~ rep("leadership_rep", -5)
    ~ rel("viktor", -1)
-
# hide: all
{
- last_pick == "own":
    Twelve people in one thread, and you were the one who went to Viktor. With Dana's name still on it. Most people forget that part. # speaker: Lev #lev
- last_pick == "dana":
    She sent it herself? With you next to her, checking the numbers? Good. It takes longer that way. Do it anyway. # speaker: Lev #lev
- else:
    It wasn't your job. It also wasn't anyone's. That's exactly the kind of job that's yours. # speaker: Lev #lev
}
~ end_episode()
-> evening_1

// ------------------------------------------------------------------
// Evening 1 - Thursday
// ------------------------------------------------------------------
= evening_1
# bg: openspace_night
Thursday. The office empties out by seven. Only the servers and Ollie are still awake.
# show: ollie pleased right
Ollie stops by your desk with his headphones around his neck.
Quiz night at Lev's café. Dana's coming, half of live ops is coming, even Teo, so the music round is lost already. You in? # speaker: Ollie
# hide: all
What do you do with your evening?
# evening
* [Take the SQL course you bookmarked last week. #icon: study #cost: energy 15]
    ~ studied_sql = true
    ~ spend_energy(15)
    ~ strain(3)
    ~ gain("analytics", 1)
    ~ gain("technical", 1)
    # bg: home_blackout
    Window functions, then a scheduled power cut. You finish the last lesson by candlelight on your phone, and the swamp in the payments tables finally looks like a map.
* [Go home and rest. It's been a long week. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # bg: home_blackout
    The lights go out at nine for the scheduled outage. You light a candle, make tea on the gas stove and sleep ten hours. You wake up human.
* [Go to quiz night with the team. #icon: social #cost: energy 10]
    ~ went_to_quiz = true
    ~ spend_energy(10)
    ~ motivate(10)
    ~ rep("team", 5)
    -> quiz_night
-
-> ep_1_4

= quiz_night
# bg: cafe_lev_night
# show: lev pleased center
On Thursdays Lev pushes the tables together, puts beer next to the croissants and calls his café a pub.
Your team is called "Off By One". Dana chose the name. Nobody argued.
# hide: lev
# show: dana pleased left
# show: teo pleased right
You lose the history round. You win the video games round with a perfect score, because Dana knows release years like other people know birthdays.
In the music round Teo stands on a chair and sings the answers instead of writing them down. You lose the music round.
# hide: teo
# show: ollie pleased right
At the edge of the table sits a young guy in a mustard sweatshirt you've seen around QA. He hasn't said a word all night.
That's Sam. Two weeks in QA. Terrified of everything, finds bugs nobody else finds. # speaker: Ollie
~ met_sam = true
At the end Lev drags out a karaoke machine older than Driftline's servers.
# hide: all
Who do you spend the last hour with?
* [Sing a duet with Dana. #icon: social]
    ~ karaoke_with = "dana"
    ~ rel("dana", 1)
    # show: dana pleased center
    You both know every word of a terrible pop song from 2009. That feels like a secret you now share.
    {romance_enabled:
        Outside, she lingers before calling a taxi, hands deep in her coat pockets.
        You're not as boring as your dashboards, {player_name}. # speaker: Dana
        Is that a compliment? # speaker: You
        It's a data point. # speaker: Dana
        ~ rom_dana = 1
    }
* [Sing a duet with Ollie. #icon: social]
    ~ karaoke_with = "ollie"
    ~ rel("ollie", 1)
    # show: ollie pleased center
    Ollie can't sing at all and does it with total conviction. You laugh so hard you miss your line twice.
    {romance_enabled:
        He walks you to the metro, talking about netcode like it's poetry. At the station he stops, as if he forgot what he wanted to say.
        See you tomorrow. Don't be late. I'll notice. # speaker: Ollie
        ~ rom_ollie = 1
    }
* [Let Teo drag you into his show tune. #icon: social]
    ~ karaoke_with = "teo"
    ~ rel("teo", 1)
    # show: teo pleased center
    Teo picks a musical number with a dance break. You end up doing the dance break. Someone films it. By morning it has four hundred views in the studio chat.
    {romance_enabled:
        Outside he buttons your coat for you, very seriously, like it's part of the act.
        You were the best part of the show. Don't let it go to your head. Let it go somewhere else. # speaker: Teo
        ~ rom_teo = 1
    }
* [Sit with Sam so he isn't alone at the edge of the table. #icon: social]
    ~ karaoke_with = "sam"
    ~ rel("sam", 2)
    ~ gain("empathy", 1)
    # show: sam worried center
    Sam talks, slowly at first. He found a bug that duplicates items, reported it, and nobody answered. He thinks he did something wrong.
    You didn't. Send it to me tomorrow. If it's what you think, it matters. # speaker: You
    # show: sam pleased center
    He smiles for the first time all night.
* [Stay at the table and talk shop with Lev. #icon: social]
    ~ karaoke_with = "lev"
    ~ rel("lev", 1)
    ~ gain("business", 1)
    # show: lev pleased center
    Lev tells you how his studio almost died in 1998 because the publisher moved a milestone by three months. You take notes on a napkin. He pretends not to notice.
-
# hide: all
-> ep_1_4

// ------------------------------------------------------------------
// 1.4 "The feature that's already there" - client promises
// ------------------------------------------------------------------
= ep_1_4
~ episode = "1.4"
# bg: openspace_day
# show: teo worried right
Friday morning. Teo is waiting at your desk with two coffees, which is never a good sign.
Tiny favour. You're joining the publisher call at eleven. Helen likes numbers, and you have numbers. # speaker: Teo
Also, tiny detail: I might have told Helen the seasonal leaderboard is already in the test build. # speaker: Teo
Is it? # speaker: You
It's in a design doc. Which is a kind of build, if you think about it. # speaker: Teo
# hide: teo
# bg: publisher_office
# show: helen neutral center pose=video_call
# show: teo worried right
The call. Helen Varga from Halvard Interactive sits behind a desk that looks like a runway. She has a notebook and a fountain pen, and she uses both.
Teo told us the seasonal leaderboard is live in the test build. I'd like to see its engagement numbers next Friday. # speaker: Helen
Teo looks at you. The leaderboard is a design doc and a hope.
* [Tell Helen it's not live yet, and offer the data you do have. #icon: work]
    ~ last_pick = "truth"
    ~ k_told_helen_truth = true
    The leaderboard isn't in the build yet - it's planned for the next season. Next Friday I can show how players use the current events, which is the best proxy we have. # speaker: You
    # show: helen pleased center pose=video_call
    I see. Thank you for being precise. I'll adjust my notes. # speaker: Helen
    She writes something with the fountain pen. It takes a while.
    # show: teo angry right
    After the call Teo doesn't look at you for the rest of the day. On Monday he brings you a coffee anyway. He doesn't say why.
    ~ rel("helen", 1)
    ~ rep("publisher", 5)
    ~ rel("teo", -1)
* [Mute the call, talk to Teo, and let him correct it himself. #icon: work]
    ~ last_pick = "teo"
    You mute and type to Teo: "You have to fix this. Now. I'll back you."
    # show: teo worried right
    He swallows and unmutes.
    Small correction from my side - the leaderboard is in design, not in the build. My mistake. # speaker: Teo
    # show: helen neutral center pose=video_call
    Noted. Please keep the roadmap and the reality in the same document, Mr Marin. # speaker: Helen
    # show: teo pleased right
    After the call Teo exhales like he's been underwater.
    Thanks. That was the most terrifying ten seconds of my year. # speaker: Teo
    ~ rel("teo", 2)
    ~ rep("publisher", 2)
    ~ gain("communication", 1)
* [Say you'll "pull the numbers" and sort it out with Teo later. #icon: work]
    ~ last_pick = "cover"
    ~ helen_burned = true
    I'll pull the numbers for next Friday. # speaker: You
    A week later there are no numbers to pull. Helen asks twice. Teo blames "a tracking issue". You sit next to him and say nothing.
    # show: helen angry center pose=video_call
    This isn't the first time, Mr Marin. I'll mention it at the milestone review. # speaker: Helen
    ~ rep("publisher", -8)
    ~ rel("helen", -1)
    ~ motivate(-10)
-
# hide: all
{
- last_pick == "truth":
    A publisher forgives a late feature. It doesn't forgive a feature that turns out to be a story. # speaker: Lev #lev
- last_pick == "teo":
    That was a long ten seconds for him. He'll grumble, and he'll remember you let him say it himself. # speaker: Lev #lev
- else:
    You didn't lie. You just stood next to one. Helen can't tell the difference, and she shouldn't have to. # speaker: Lev #lev
}
~ end_episode()
-> weekend_meetup

// ------------------------------------------------------------------
// Weekend - the fan meetup
// ------------------------------------------------------------------
= weekend_meetup
# bg: home_blackout
Saturday. The outage schedule keeps your block dark until noon. You sit by the lantern with a cold coffee when your phone buzzes twice.
{rel_teo >= 0:
    Teo: "Driftline fan meetup at the expo hall today! Real players, real complaints, free stickers. Come see who we build this for."
- else:
    The community channel: "Driftline fan meetup at the expo hall today, all staff welcome."
}
{met_sam:
    {karaoke_with == "sam":
        Sam: "Sorry to write on a Saturday. I didn't send it yesterday - I wanted to be sure first. I reproduced it. 100% of the time. Can you look?"
    - else:
        Sam: "Sorry to write on a Saturday. The duplication bug - I reproduced it. 100% of the time. What do I do?"
    }
}
# evening
* [Go to the fan meetup and talk to real players. #icon: social #cost: energy 10]
    ~ went_to_meetup = true
    ~ spend_energy(10)
    ~ motivate(10)
    ~ rep("players", 5)
    ~ gain("business", 1)
    # bg: expo_booth
    # show: teo pleased center
    A hall full of people in homemade captain hats. A boy of twelve explains to you, very patiently, why the bait prices are a crime.
    A woman who plays every night after her shift shows you her boat. She named it after her late dog.
    For the first time the numbers in your dashboards have faces.
    {romance_enabled && rom_teo == 1:
        Teo finds you by the sticker table at closing time.
        See? This is why I promise too much. They deserve too much. # speaker: Teo
        He walks you out and doesn't let go of your hand right away.
        ~ rom_teo = 2
    - else:
        This is why I promise too much. They deserve too much. # speaker: Teo
    }
* {met_sam} [Help Sam write up the duplication bug properly. #icon: work #cost: energy 10]
    ~ helped_sam = true
    ~ spend_energy(10)
    ~ strain(3)
    ~ rel("sam", 2)
    ~ gain("technical", 1)
    # bg: cafe_lev
    # show: sam worried center
    You meet Sam at Lev's café. He has eleven pages of notes and is ashamed of all of them.
    Together you turn them into one page: steps, frequency, impact. A player can duplicate any rare item by disconnecting at the right second.
    # show: sam pleased center
    That's... a lot more serious than I thought. # speaker: Sam
    You send it to Ollie and Marta with Sam's name on top. On Monday it is the top priority of the platform team.
* [Do nothing at all. Sleep, walk, cook, no laptop. #icon: rest]
    ~ rest(25)
    ~ recover(8)
    # bg: riverside_evening
    You walk along the river, buy too many tomatoes at the market and cook something with all of them. The laptop stays closed.
-
# hide: all
-> chapter1_part2
