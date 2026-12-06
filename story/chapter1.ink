// Chapter 1 - The Analyst. Episodes 1.1-1.8, two evenings, a weekend and the track choice.

=== chapter1 ===
~ chapter = 1
# title: Chapter 1 - The Analyst
-> ep_1_1

// ------------------------------------------------------------------
// 1.1 "Polish it by lunch" - expectations
// ------------------------------------------------------------------
= ep_1_1
~ episode = "1.1"
# bg: openspace_day
# show: marta worried center
Day 1 retention dropped two points after the fishing update. Can you take a look? Polish it by lunch. # speaker: Marta
"Polish it" could mean a chart in Slack. It could mean a deck for Viktor.
* [Ask Marta who will see it and how deep she needs the answer by lunch. #icon: work]
    ~ k_clarified_brief = true
    # show: marta pleased center
    Good question. It's for me, to decide if we pause the event. One chart and your best guess. # speaker: Marta
    You send a clear chart at 12:40 with one paragraph: the drop is new players on Android, and the tutorial crashes for them.
    ~ rel(rel_marta, 1)
    ~ gain(communication, 1)
    ~ spend_energy(5)
* [Send a rough but honest answer by lunch and say what you haven't checked yet. #icon: work]
    You send a quick chart and three lines: what you know, what you don't, what you'd check next.
    # show: marta neutral center
    Fine. Next time ask me what I need it for. I would have told you to skip the cohort split. # speaker: Marta
    ~ gain(analytics, 1)
    ~ spend_energy(10)
* [Skip lunch and build a full deck on every cohort and every platform. #cost: energy 20]
    ~ spend_energy(20)
    You deliver twenty-two slides at 13:55.
    # show: marta worried center
    I needed one chart at twelve. I paused the event without you. # speaker: Marta
    ~ rel(rel_marta, -1)
    ~ gain(analytics, 1)
-
~ end_episode()
-> ep_1_2

// ------------------------------------------------------------------
// 1.2 "Give me a date" - estimates
// ------------------------------------------------------------------
= ep_1_2
~ episode = "1.2"
# bg: marta_office
# show: marta neutral center
Viktor wants a churn dashboard for the publisher review. When can you have it? # speaker: Marta
You have never seen the payments tables. They could be clean. They could be a swamp.
* [Give a range with your assumptions and promise an update after day one. #icon: work]
    ~ k_estimates_honest = true
    Four to eight days. Four if the payments data is clean, eight if it isn't. I'll know tomorrow evening. # speaker: You
    # show: marta pleased center
    That I can plan around. Tell me tomorrow. # speaker: Marta
    The data is a swamp. On day two you tell her: eight days. Nobody is surprised.
    ~ rel(rel_marta, 1)
    ~ rep(leadership_rep, 3)
    ~ gain(organisation, 1)
* [Say Friday. A confident date looks professional on your second week. #icon: work]
    Friday. # speaker: You
    # show: marta pleased center
    Great. I'll tell Viktor. # speaker: Marta
    The data is a swamp. On Thursday night you are still in it.
    ~ spend_energy(20)
    ~ strain(3)
    # show: marta angry center
    On Friday Marta has to tell Viktor the date has moved. She does not enjoy it.
    ~ rel(rel_marta, -1)
    ~ rep(leadership_rep, -5)
* [Refuse to name any date until you have looked at the data. #icon: work]
    I can't estimate what I haven't seen. # speaker: You
    # show: marta worried center
    Viktor won't accept "I don't know". Give me something to work with. # speaker: Marta
    You never give her a number. She gives Viktor one herself - and it's wrong.
    ~ rel(rel_marta, -1)
    ~ gain(analytics, 1)
-
~ end_episode()
-> ep_1_3

// ------------------------------------------------------------------
// 1.3 "Someone should send it to Viktor" - no owner
// ------------------------------------------------------------------
= ep_1_3
~ episode = "1.3"
# bg: openspace_day
# show: dana neutral left
Dana Petrenko - the other analyst, hired three months before you - leans over your monitor.
Look. Revenue in the board report is double-counting refunds. Someone should send it to Viktor before Monday. # speaker: Dana
# show: marta worried right
Marta reads the thread in the team channel, types "good catch", and goes into a meeting.
Twelve people saw it. Nobody owns it.
* [Write to Viktor yourself, with the numbers, and credit Dana for the catch. #icon: work]
    ~ k_owned_the_bug = true
    # bg: viktor_office
    # show: viktor angry center
    Double-counting? In the board report? Who built this? # speaker: Viktor
    Dana found it this morning. The fix is ready; the corrected number is 6% lower. # speaker: You
    # show: viktor neutral center
    …Fine. Send me the corrected slide in an hour. # speaker: Viktor
    ~ rel(rel_viktor, 1)
    ~ rep(leadership_rep, 3)
    ~ rel(rel_dana, 1)
    ~ gain(leadership, 1)
* [Encourage Dana to send it herself - she found it, it's her win. #icon: work]
    You found it. It should come from you. I'll help with the numbers. # speaker: You
    # show: dana worried left
    Viktor eats analysts for breakfast. # speaker: Dana
    Then he'll eat both of us. Together it's more filling. # speaker: You
    # show: dana pleased left
    She sends it. Viktor answers with one word: "Thanks."
    ~ rel(rel_dana, 2)
    ~ gain(empathy, 1)
* [Leave it to Marta. She saw the thread, it's her call. #icon: rest]
    On Monday the board sees the wrong number. On Tuesday Viktor sees the thread.
    # bg: viktor_office
    # show: viktor angry center
    Twelve people knew. Twelve! Nobody thought to tell me? # speaker: Viktor
    ~ rep(leadership_rep, -5)
    ~ rel(rel_viktor, -1)
-
~ end_episode()
-> evening_1

// ------------------------------------------------------------------
// Evening 1 - Thursday
// ------------------------------------------------------------------
= evening_1
# bg: openspace_night
Thursday. The office empties out by seven.
# show: ollie pleased right
Ollie Brandt - the network engineer everyone is a bit afraid of - stops by your desk with his headphones on his neck.
Quiz night at Lev's café. Dana's coming, half of live ops is coming. You in? # speaker: Ollie
What do you do with your evening?
# evening
* [Take the SQL course you bookmarked last week. #icon: study #cost: energy 15]
    ~ studied_sql = true
    ~ spend_energy(15)
    ~ gain(analytics, 1)
    ~ gain(technical, 1)
    # hide: all
    # bg: home_blackout
    Window functions, then a scheduled power cut. You finish the last lesson by candlelight on your phone.
* [Go home and rest. It's been a long week. #icon: rest]
    ~ rest(25)
    ~ recover(5)
    # hide: all
    # bg: home_blackout
    The lights go out at nine for the scheduled outage. You sleep ten hours and wake up human.
* [Go to quiz night with the team. #icon: social #cost: energy 10]
    ~ went_to_quiz = true
    ~ spend_energy(10)
    ~ motivate(10)
    ~ rep(team, 5)
    -> quiz_night
-
-> ep_1_4

= quiz_night
# bg: cafe_lev
# show: lev pleased center
On Thursdays Lev pushes the tables together and turns his café into a pub.
# show: dana pleased left
# show: ollie pleased right
Your team loses the history round, wins the video-games round, and argues about the music round until closing.
At the end Lev drags out a karaoke machine older than Driftline's servers.
# hide: lev
Who do you sing with?
* [Sing a duet with Dana. #icon: social]
    ~ karaoke_with = "dana"
    ~ rel(rel_dana, 1)
    # show: dana pleased left
    You both know every word of a terrible pop song from 2009. That feels like a secret.
    {romance_enabled:
        Outside, she lingers before calling a taxi.
        You're not as boring as your dashboards, {player_name}. # speaker: Dana
        ~ rom_dana = 1
    }
* [Sing a duet with Ollie. #icon: social]
    ~ karaoke_with = "ollie"
    ~ rel(rel_ollie, 1)
    # show: ollie pleased right
    Ollie can't sing at all and does it with total conviction. You laugh so hard you miss your line.
    {romance_enabled:
        He walks you to the metro, talking about netcode like it's poetry. At the station he stops, as if he forgot what he wanted to say.
        See you tomorrow. Don't be late. I'll notice. # speaker: Ollie
        ~ rom_ollie = 1
    }
* [Stay at the table and talk shop with Lev. #icon: social]
    ~ karaoke_with = "lev"
    ~ rel(rel_lev, 1)
    ~ gain(business, 1)
    # hide: all
    # show: lev pleased center
    Lev tells you how his studio almost died because the publisher moved a milestone. You take notes on a napkin.
-
# hide: all
-> ep_1_4

// ------------------------------------------------------------------
// 1.4 "The feature that's already there" - client promises
// ------------------------------------------------------------------
= ep_1_4
~ episode = "1.4"
# bg: publisher_office
# show: helen neutral center
A video call with Halvard Interactive. Helen Varga, their producer, sits behind a desk that looks like a runway.
Teo told us the seasonal leaderboard is already live in the test build. I'd like to see its engagement numbers on Friday. # speaker: Helen
# show: teo worried right
Teo looks at you. The leaderboard is a design doc and a hope.
* [Tell Helen it's not live yet, and offer the data you do have. #icon: work]
    ~ k_told_helen_truth = true
    The leaderboard isn't in the build yet - it's planned for the next season. I can show how players use the current events on Friday. # speaker: You
    # show: helen neutral center
    I see. Thank you for being precise. I'll adjust my notes. # speaker: Helen
    # show: teo angry right
    After the call Teo doesn't look at you for the rest of the day.
    ~ rel(rel_helen, 1)
    ~ rep(publisher, 5)
    ~ rel(rel_teo, -1)
* [Mute the call, talk to Teo, and let him correct it himself. #icon: work]
    You mute and type to Teo: "You have to fix this. I'll back you."
    # show: teo worried right
    He unmutes. Small correction from my side - the leaderboard is in design, not in the build. My mistake. # speaker: Teo
    # show: helen neutral center
    Noted. Please keep the roadmap and the reality in the same document. # speaker: Helen
    ~ rel(rel_teo, 1)
    ~ rep(publisher, 2)
    ~ gain(communication, 1)
* [Say you'll "pull the numbers" and sort it out with Teo later. #icon: work]
    I'll pull the numbers for Friday. # speaker: You
    On Friday there are no numbers to pull. Helen asks twice. Teo blames "a tracking issue".
    # show: helen angry center
    Twice in one month. I'll mention this at the milestone review. # speaker: Helen
    ~ rep(publisher, -8)
    ~ rel(rel_helen, -1)
    ~ motivate(-10)
-
# hide: all
~ end_episode()
-> ep_1_5

// ------------------------------------------------------------------
// 1.5 "Fix the numbers" - truth upward
// ------------------------------------------------------------------
= ep_1_5
~ episode = "1.5"
# bg: openspace_day
# show: teo neutral right
The anniversary campaign brought thirty thousand new players. It also brought a wave of refunds from a broken bundle.
Viktor is presenting the campaign to the board. Can you make the chart without the refund spike? It's a one-off, it's noise. # speaker: Teo
* [Show the full numbers and add one line explaining the refund spike. #icon: work]
    ~ k_teo_numbers = "full"
    # show: teo angry right
    You're going to make the campaign look like a failure. # speaker: Teo
    It made thirty thousand players. The bundle cost us some. Both are true. # speaker: You
    Viktor uses your slide. The board asks about the bundle, and Viktor has an answer ready.
    ~ rep(leadership_rep, 3)
    ~ rel(rel_teo, -1)
    ~ gain(business, 1)
* [Remove the refunds but put the full number in a footnote. #icon: work]
    ~ k_teo_numbers = "footnote"
    # show: teo pleased right
    Perfect, nobody reads footnotes. # speaker: Teo
    Someone on the board reads footnotes.
    ~ rel(rel_teo, 1)
    ~ rep(leadership_rep, -2)
* [Rebuild the chart so refunds sit with the broken bundle, not the campaign. #req: analytics>=4 #icon: work]
    ~ k_teo_numbers = "rebuilt"
    You split the campaign and the bundle into two clean lines. The campaign looks good. The bundle looks like what it was.
    # show: teo pleased right
    That's… actually fair to everyone. How did you do that? # speaker: Teo
    ~ rel(rel_teo, 1)
    ~ rep(leadership_rep, 5)
    ~ gain(analytics, 1)
* [Refuse, and tell Marta that Teo asked you to hide refunds. #icon: work]
    ~ k_teo_numbers = "escalated"
    # show: marta worried left
    Marta sighs. I'll talk to him. Next time talk to him first - he's not a villain, he's scared of Viktor. # speaker: Marta
    ~ rel(rel_teo, -2)
    ~ rel(rel_marta, 1)
-
# hide: all
~ end_episode()
-> weekend_ollie

// ------------------------------------------------------------------
// 1.6 "Just this weekend" - rescue a peer's project (weekend)
// ------------------------------------------------------------------
= weekend_ollie
~ episode = "1.6"
# bg: openspace_night
# show: ollie worried center
Friday, 19:40. Ollie hasn't left his desk since lunch.
The latency pipeline died. Monday morning I present netcode numbers to Viktor, and I have no numbers. # speaker: Ollie
{rom_ollie == 1: He doesn't ask. He just looks at you, then at the empty chair next to him.}
Could you give me the weekend? Just this one. # speaker: Ollie
* [Help on Saturday, and say clearly that Sunday is yours. #icon: work #cost: energy 15]
    ~ spend_energy(15)
    ~ rel(rel_ollie, 1)
    ~ gain(technical, 1)
    Saturday, then. Sunday I'm offline. # speaker: You
    # show: ollie pleased center
    Deal. One day with you beats three days alone with this thing. # speaker: Ollie
    By Saturday night the pipeline limps along. On Sunday your phone stays face down.
    ~ recover(5)
* [Give him the whole weekend. #icon: work #cost: energy 30]
    ~ k_weekend_for_ollie = true
    ~ spend_energy(30)
    ~ strain(8)
    ~ rel(rel_ollie, 2)
    ~ gain(technical, 1)
    Two days of logs, cold pizza and Ollie's terrible playlists. On Sunday at 23:00 the graphs come back to life.
    {romance_enabled && rom_ollie == 1:
        # show: ollie pleased center
        He leans back, rubs his eyes, and for a second rests his head on your shoulder.
        I owe you. Not pizza - something real. Dinner. Next week. # speaker: Ollie
        ~ rom_ollie = 2
    - else:
        # show: ollie pleased center
        I owe you. Seriously. # speaker: Ollie
    }
* [Find the root cause tonight instead of patching it all weekend. #check: technical 4 #icon: work]
    ~ check_used = true
    ~ spend_energy(10)
    {check_result:
        You find it at 22:15: a timezone bug in one join. One line. The pipeline is green by midnight.
        # show: ollie pleased center
        One line. I spent six hours on it. Who ARE you? # speaker: Ollie
        ~ rel(rel_ollie, 2)
        ~ gain(technical, 1)
        ~ rest(10)
    - else:
        You chase a theory until 3 a.m. and it's wrong. Saturday you're useless; Ollie fixes it alone on Sunday.
        # show: ollie worried center
        Thanks for trying. Next time maybe don't bet the night on a hunch. # speaker: Ollie
        ~ spend_energy(15)
        ~ strain(5)
    }
* [Say no, and suggest he tells Viktor the numbers will be late. #icon: rest]
    ~ rest(10)
    # show: ollie angry center
    Viktor doesn't do "late". Forget it, I'll manage. # speaker: Ollie
    ~ rel(rel_ollie, -1)
    ~ gain(organisation, 1)
-
# hide: all
~ end_episode()
-> ep_1_7

// ------------------------------------------------------------------
// 1.7 "Rate your colleagues" - personal gain
// ------------------------------------------------------------------
= ep_1_7
~ episode = "1.7"
# bg: viktor_office
# show: viktor neutral center
Performance review season. Viktor calls you in personally - he never does that with juniors.
We're building a Live Events team. One of you two analysts will lead it. I want your honest view of Dana. Strictly between us. # speaker: Viktor
# show: viktor pleased center
Honest feedback is a leadership trait, {player_name}. I notice who has it. # speaker: Viktor
* [Give a fair, specific picture: her strengths and where she struggles. #icon: work]
    ~ k_rated_dana = "fair"
    Dana finds problems nobody else sees. She's less patient when she has to explain them. # speaker: You
    # show: viktor neutral center
    Balanced. Fine. # speaker: Viktor
    ~ gain(leadership, 1)
    ~ rep(leadership_rep, 2)
* [Only praise her. Peers shouldn't rate each other for the boss. #icon: work]
    ~ k_rated_dana = "praised"
    She's excellent. I'd rather not rank colleagues behind their backs. # speaker: You
    # show: viktor angry center
    I didn't ask for loyalty, I asked for data. # speaker: Viktor
    ~ rep(leadership_rep, -3)
    ~ rel(rel_dana, 1)
* [Hint that Dana struggles with people. It's true enough, and it helps you. #icon: work]
    ~ k_rated_dana = "undercut"
    She's sharp. Maybe not ready to lead people yet. # speaker: You
    # show: viktor pleased center
    Useful. Thank you. # speaker: Viktor
    ~ rep(leadership_rep, 3)
    ~ motivate(-5)
-
# hide: all
~ end_episode()
-> evening_2

// ------------------------------------------------------------------
// Evening 2 - the night before the decision
// ------------------------------------------------------------------
= evening_2
# bg: openspace_night
Tomorrow Marta will talk to you and Dana about the Live Events lead.
{
- karaoke_with == "dana" && romance_enabled && rom_dana == 1:
    A message from Dana: "Walk after work? Not about tomorrow. Promise."
- karaoke_with == "ollie" && romance_enabled && rom_ollie >= 1:
    A message from Ollie: "Dinner I owe you. Tonight? You choose the place, I choose nothing."
- went_to_quiz:
    The team chat is planning another quiz night. Someone made a poll.
}
# evening
* {romance_enabled && rom_dana == 1} [Walk along the river with Dana. #icon: romance #romance #cost: energy 5]
    ~ spend_energy(5)
    ~ motivate(10)
    # bg: cafe_lev
    # show: dana pleased center
    You end up at Lev's café after closing. Lev pretends not to see you and leaves the light on.
    Whatever happens tomorrow - I don't want this to be weird. # speaker: Dana
    Then let's not make it weird. # speaker: You
    She kisses you, quickly, like she's checking if it's allowed. Then she laughs and orders two teas.
    ~ rom_dana = 2
    ~ rel(rel_dana, 1)
* {romance_enabled && rom_ollie >= 1} [Dinner with Ollie. #icon: romance #romance #cost: energy 5]
    ~ spend_energy(5)
    ~ motivate(10)
    # bg: cafe_lev
    # show: ollie pleased center
    Ollie chose Lev's café anyway. He talks less than usual and listens more.
    Late, at your door, neither of you says goodnight.
    Come in for a drink? # speaker: You
    You open the wine you were saving for a special occasion. Apparently this is one. Two glasses, the playlist he pretends not to like, his hand finding yours on the sofa.
    He kisses you, slowly this time, like there's nowhere else to be.
    The door closes. The rest of the night stays behind it.
    ~ rom_ollie = 3
    ~ rel(rel_ollie, 1)
    ~ rest(10)
* [Prepare for tomorrow: list what you've done and what you'd do as lead. #icon: study #cost: energy 10]
    ~ spend_energy(10)
    ~ gain(organisation, 1)
    ~ gain(leadership, 1)
    # bg: home_blackout
    One page. Three wins, two mistakes, one plan. You read it out loud to the fridge.
* [Rest. Whatever happens, happens. #icon: rest]
    ~ rest(25)
    ~ recover(8)
    # bg: home_blackout
    You cook something real for the first time in two weeks and sleep before midnight.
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
There's one lead role on the new Live Events team. You're both good. I'd rather you two decide between yourselves. # speaker: Marta
Marta leaves the room. Dana looks at the door, then at you.
{k_rated_dana == "undercut": Dana's jaw is tight. Someone has told her about the review. In this office, someone always does.}
{rom_dana >= 2: Last night still hangs between you - warm, and a little awkward in a meeting room.}
* [Propose clear criteria together and ask Marta to make the final call. #icon: work]
    ~ k_dana_promotion_fair = true
    Let's not fight in a closed room. We each write what the team needs, and Marta decides. # speaker: You
    # show: dana neutral left
    …Fine. That's fair. # speaker: Dana
    {
    - leadership >= 3 || k_owned_the_bug:
        ~ lead_live_events = "you"
        Marta picks you. Dana shakes your hand. She means it - mostly.
        ~ rel(rel_dana, 0)
    - else:
        ~ lead_live_events = "dana"
        Marta picks Dana. It stings, but the process was clean, and you were part of it.
        ~ rel(rel_dana, 1)
    }
    ~ rel(rel_marta, 2)
    ~ gain(leadership, 1)
* [Step back for Dana - she's been here longer and wants it more. #icon: work]
    ~ k_dana_promotion_fair = true
    ~ lead_live_events = "dana"
    Take it. You've earned it, and I'd rather learn the job first. # speaker: You
    # show: dana pleased left
    You're sure? # speaker: Dana
    I'm sure. Just don't make me regret it. # speaker: You
    ~ rel(rel_dana, 2)
    ~ gain(empathy, 1)
    ~ motivate(-5)
* [Make your case for yourself, with your wins on the table. #icon: work]
    ~ lead_live_events = "you"
    I want it. Here's what I've done in two months and what I'd do with the team. # speaker: You
    {
    - k_rated_dana == "undercut":
        # show: dana angry left
        And what you told Viktor about me. That was part of your case too, right? # speaker: Dana
        You get the role. You lose something harder to get back.
        ~ rel(rel_dana, -3)
        ~ rep(team, -5)
    - else:
        # show: dana neutral left
        Good pitch. I'd have made the same one. Congratulations - I'll be watching. # speaker: Dana
        ~ rel(rel_dana, -1)
    }
    ~ gain(leadership, 1)
-
{rom_dana >= 2:
    Later, Dana catches you in the corridor and squeezes your hand. Dinner on Friday. Whoever leads, you're paying. # speaker: Dana
}
# hide: all
~ end_episode()
-> track_choice

// ------------------------------------------------------------------
// Track choice
// ------------------------------------------------------------------
= track_choice
# bg: openspace_day
# show: marta neutral left
# show: ollie neutral right
The same week, two offers.
{lead_live_events == "you":
    Live Events is yours. It means people, plans and fewer hours in SQL. # speaker: Marta
- else:
    Dana leads Live Events. I want you as her deputy - and in a year, your own team. # speaker: Marta
}
Or come to the platform team. We need someone who understands data AND the engine. Less meetings, harder problems. # speaker: Ollie
{technical >= 4: Ollie looks like he already decided for you.}
{leadership >= 3: Marta looks like she already decided for you.}
* [Management: lead people, plans and decisions. #icon: work]
    ~ track = "management"
    {lead_live_events == "you":
        ~ role = "Team Lead, Live Events"
    - else:
        ~ role = "Deputy Lead, Live Events"
    }
    # show: marta pleased left
    Good. Your first problem starts Monday. It's called "people". # speaker: Marta
    ~ rel(rel_marta, 1)
* [Engineering: go deep into data and the game's tech. #icon: study]
    ~ track = "engineering"
    ~ role = "Data Engineer, Platform"
    # show: ollie pleased right
    Bring a mug. The servers don't sleep, so neither do we. Kidding. Mostly. # speaker: Ollie
    ~ rel(rel_ollie, 1)
    {rom_ollie >= 2:
        He squeezes your shoulder on the way out, a second longer than a colleague would.
    }
-
# hide: all
-> chapter1_end

= chapter1_end
# chapter_end: 1
# bg: cafe_lev
# show: lev neutral center
So. Two months. What did you learn about Kettlefish? # speaker: Lev
{
- k_clarified_brief && k_estimates_honest:
    You ask what a task is for and you give ranges, not wishes. That's rarer than talent. # speaker: Lev #lev
- k_estimates_honest:
    Your estimates are honest. Now learn to ask what the work is for before you start it. # speaker: Lev #lev
- else:
    You work hard. Next chapter, try working on the right thing first. # speaker: Lev #lev
}
{
- k_rated_dana == "undercut":
    # show: lev worried center
    And Dana. You won a point with Viktor and paid with trust. Viktor forgets; Dana won't. # speaker: Lev #lev
- k_dana_promotion_fair:
    # show: lev pleased center
    You let a fair process decide instead of a fight. People remember who kept the room clean. # speaker: Lev #lev
}
{burnout >= 20: You look tired. Burnout doesn't arrive - it accumulates. Take a real weekend. # speaker: Lev #lev}
# show: lev pleased center
To the next chapter. # speaker: Lev
# title: Chapter 2 - coming soon
Thank you for playing the first chapter of Kettlefish.
-> END
