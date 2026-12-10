// Prologue - First week. Episode 0.1 "No due date".

=== prologue ===
~ chapter = 0
~ episode = "0.1"
# title: Prologue - First Week
# bg: openspace_day
Kettlefish. A hundred and forty people, one live game, and a flooded world full of boats.
Driftline has two million players, a publisher that pays by milestone, and a server bill nobody likes to talk about.
On Monday it also has you.
-> first_morning

= first_morning
# bg: openspace_day
The open space smells of coffee, cardboard and someone's brand new mechanical keyboard.
A poster of a rusty salvage boat hangs over the kitchen. Under it someone has written in marker: "SHIP IT. THEN FIX IT. THEN SHIP IT AGAIN."
# show: marta neutral center
You must be {player_name}. Marta Koval, Live Ops and Analytics. # speaker: Marta
She shakes your hand like she's checking the grip of a tool.
Your laptop is on the second desk by the window. Access should work. If it doesn't, that's your first task. # speaker: Marta
And my second task? # speaker: You
# show: marta pleased center
Figure out what matters here. I don't hand out to-do lists. People who need them leave in a month. # speaker: Marta
That sounds like a test. # speaker: You
Everything is a test. Most of them are graded by Viktor. Good luck. # speaker: Marta
She is already walking away, phone to her ear, saying "no, the other region" to someone.
# hide: marta
-> standup

= standup
# bg: meeting_room
# show: dana neutral left
# show: ollie neutral right
At eleven the live ops team gathers around a screen full of graphs. Nobody sits.
Dana Petrenko, the other analyst, gives the numbers in twenty seconds flat. She doesn't look at her notes.
Daily actives down one percent, revenue flat, tutorial completion down three. I'm on it. # speaker: Dana
# show: ollie worried right
Tutorial is fine. Your funnel counts players who rage-quit before the tutorial loads. That's my servers, not the design. # speaker: Ollie
# show: dana angry left
Then fix your servers and my funnel will be fine. # speaker: Dana
Ollie Brandt, network engineer. He looks at you for the first time.
# show: ollie pleased right
New analyst? Rule one: trust the logs, not the slides. Rule two: Dana's slides are usually right. Don't tell her I said that. # speaker: Ollie
# show: dana pleased left
I heard that. # speaker: Dana
# hide: all
-> teo_request

= teo_request
# bg: openspace_day
# show: teo pleased right
After the stand-up a man in a sky-blue linen shirt, phone in hand, slides into the chair next to yours.
Hey, new analyst! Teo Marin, marketing and community. Welcome aboard. # speaker: Teo
Small thing - could you pull how players feel about the new fishing update? Reddit, Discord, reviews. No rush. Whenever. # speaker: Teo
He's gone before you can ask anything else, already filming a short video for the community channel by the window.
"Whenever" can mean tonight. It can also mean never. Your own list for the week already has three lines: get your access working, read every dashboard, learn who owns what.
* [Ask Teo what the numbers are for and by when he needs them. #icon: work]
    ~ last_pick = "clarify"
    ~ k_clarified_brief = true
    You catch him at the coffee machine between two takes.
    # show: teo worried right
    Oh. Right. It's for the Friday sync with the publisher. Friday morning, ideally. # speaker: Teo
    And honestly, I just need to know if people hate the bait prices. Yes or no, and how loud. # speaker: Teo
    That's a one-hour job, not a three-day one. Good to know.
    You send him one chart on Thursday: yes, they hate the prices, and the loudest ones are the players who pay the most.
    # show: teo pleased right
    That's exactly my argument for the publisher. You're my new favourite person. # speaker: Teo
    ~ rel("teo", 1)
    ~ gain("communication", 1)
    ~ spend_energy(5)
* [Stay late tonight and send him a full sentiment report by morning. #cost: energy 20]
    ~ last_pick = "overdeliver"
    ~ spend_energy(20)
    ~ strain(6)
    You stay until the cleaners arrive. Forty slides, every channel, every complaint, a word cloud you are secretly proud of.
    # show: teo pleased right
    Whoa. This is... a lot. Thanks! I'll read it... at some point. # speaker: Teo
    On Friday he shows the publisher one slide out of forty. The one with the bait prices.
    He needed one number. You gave him forty slides and a bad night's sleep.
    ~ rel("teo", 1)
    ~ gain("analytics", 1)
* [Put it after your own list. "Whenever" means it can wait. #icon: rest]
    ~ last_pick = "wait"
    You spend the week on your list: access, dashboards, who owns what. It's useful. Teo doesn't ask again.
    On Friday at 9:10 Teo appears at your desk, pale.
    # show: teo angry right
    The publisher call is in twenty minutes. Do you have anything? Anything at all? # speaker: Teo
    You have nothing. He goes in with nothing and comes out with a frown you will see again.
    ~ rel("teo", -1)
    ~ rep("team", -3)
-
# hide: all
-> all_hands

= all_hands
# bg: openspace_day
# show: rina pleased center outfit=evening pose=arms_open
On Friday afternoon the whole studio squeezes into the open space for the all-hands.
Rina Sol, the founder, stands on a chair because the stage is still in a box from the move.
Two years ago Driftline was a prototype with one boat and a bug that made the sea solid. Today two million people sail in it. # speaker: Rina
Next season we add cities. Real cities, sinking slowly, with players rebuilding them. I've wanted this since the first sketch. # speaker: Rina
Somebody near you whispers: "And the publisher wants it in four months."
# show: rina neutral center outfit=evening pose=arms_open
Welcome to everyone who joined this week. Ask stupid questions now. In a month they'll be expensive. # speaker: Rina
# hide: all
-> prologue_lev

= prologue_lev
# bg: cafe_lev
In the evening you stop by the small café near your flat.
# show: lev neutral center
The owner, Lev, built one of the first game studios in Kyiv back in the nineties. Now he bakes bad croissants, gives good advice and never lets you pay for the second coffee.
So. First week. What did they ask you to do? # speaker: Lev
You tell him about Marta who gives no instructions, Dana who gives numbers without notes, Ollie who trusts logs, and Teo and his "whenever".
{
- last_pick == "clarify":
    # show: lev pleased center
    You asked what it was for. Most people don't - they're afraid of looking slow. # speaker: Lev #lev
    A request without a deadline is a question, not a gift. Asking cost you five minutes and saved you three days. # speaker: Lev #lev
    ~ rel("lev", 1)
- last_pick == "overdeliver":
    A night of work for a "whenever". Your report was good, and nobody needed most of it. # speaker: Lev #lev
    Next time ask what decision the work feeds. The decision tells you the size of the job. # speaker: Lev #lev
- else:
    # show: lev worried center
    "Whenever" belonged to Teo. The empty slide on Friday belongs to you now. # speaker: Lev #lev
    You don't have to drop everything. Just ask one question: by when, and for what. # speaker: Lev #lev
}
# show: lev pleased center
And Marta? # speaker: Lev
She says she doesn't hand out to-do lists. # speaker: You
Good. Then she will judge you by the list you make yourself. Write it on Monday morning, before anyone else writes it for you. # speaker: Lev
Come back next week. I want to hear who in that office you trust, and why. # speaker: Lev
~ end_episode()
-> chapter1
