// Prologue — First day. Episode 0.1 "No due date".

=== prologue ===
~ chapter = 0
~ episode = "0.1"
# title: Prologue — First Day
# bg: keyart_driftline
Kettlefish. A hundred and forty people, one live game, and a flooded world full of boats.
Driftline has two million players and a publisher who pays by milestone.
Today it also has you.
-> first_morning

= first_morning
# bg: openspace_day
The open space smells of coffee and someone's new keyboard.
# show: marta neutral center
You must be {player_name}. Marta Koval, Live Ops and Analytics. # speaker: Marta
Your laptop is on the second desk by the window. Access should work. If it doesn't, that's your first task. # speaker: Marta
And your second? # speaker: You
# show: marta pleased center
Figure out what matters here. I don't hand out to-do lists. # speaker: Marta
She is already walking away, phone to her ear.
# hide: marta
Nobody tells you what to do for two hours. Then a message pops up.
-> teo_request

= teo_request
# show: teo pleased right
Hey, new analyst! Teo, marketing and community. Welcome aboard. # speaker: Teo
Small thing — could you pull how players feel about the new fishing update? Reddit, Discord, reviews. No rush. Whenever. # speaker: Teo
He's gone before you can ask anything else.
"Whenever" can mean tonight. It can also mean never.
* [Ask Teo what the numbers are for and by when he needs them. #icon: work]
    ~ k_clarified_brief = true
    You catch him at the coffee machine.
    # show: teo worried right
    Oh. Right. It's for the Friday sync with the publisher. Friday morning, ideally. # speaker: Teo
    And honestly, I just need to know if people hate the bait prices. # speaker: Teo
    That's a one-hour job, not a three-day one. Good to know.
    ~ rel(rel_teo, 1)
    ~ gain(communication, 1)
    ~ spend_energy(5)
* [Stay late tonight and send him a full sentiment report by morning. #cost: energy 20]
    ~ spend_energy(20)
    ~ strain(3)
    You stay until the cleaners arrive. Forty slides, every channel, every complaint.
    # show: teo pleased right
    Whoa. This is… a lot. Thanks! I'll read it… at some point. # speaker: Teo
    He needed one number. You gave him forty slides.
    ~ rel(rel_teo, 1)
    ~ gain(analytics, 1)
* [Put it after Marta's tasks. "Whenever" means it can wait. #icon: rest]
    On Friday at 9:10 Teo appears at your desk, pale.
    # show: teo angry right
    The publisher call is in twenty minutes. Do you have anything? # speaker: Teo
    You have nothing. He goes in with nothing.
    ~ rel(rel_teo, -1)
    ~ rep(team, -3)
-
# hide: all
-> prologue_lev

= prologue_lev
# bg: cafe_lev
In the evening you stop by the small café near your flat.
# show: lev neutral center
The owner, Lev, built one of the first game studios in Kyiv back in the nineties. Now he bakes bad croissants and gives good advice.
So. First day. What did they ask you to do? # speaker: Lev
You tell him about Teo and "whenever".
{
- k_clarified_brief:
    # show: lev pleased center
    You asked what it was for. Most people don't — they're afraid of looking slow. # speaker: Lev #lev
    A request without a deadline is a question, not a gift. Asking cost you five minutes and saved you three days. # speaker: Lev #lev
    ~ rel(rel_lev, 1)
- energy < 70:
    A night of work for a "whenever". Your report was good, and nobody needed it. # speaker: Lev #lev
    Next time ask what decision the work feeds. The decision tells you the size of the job. # speaker: Lev #lev
- else:
    # show: lev worried center
    "Whenever" belonged to Teo. The empty slide on Friday belongs to you now. # speaker: Lev #lev
    You don't have to drop everything. Just ask one question: by when, and for what. # speaker: Lev #lev
}
# show: lev pleased center
Come back tomorrow. Tell me what Marta does when she gives no instructions. # speaker: Lev
~ end_episode()
-> chapter1
