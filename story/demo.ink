VAR karaoke_with_ollie = false

=== demo ===
Your first day on the live-ops team. # title: First shift # event: demo_start
The last of the overnight alerts disappears from the wall monitor just as you find your desk. # bg: openspace_day # show: marta neutral left
At the desk beside yours, someone has taped the release calendar to the wall. The holiday event starts on Friday. Half the dates are crossed out by hand.
Good morning, {player_name}. I need one page on yesterday's drop in returning players before the publisher call. # speaker: Marta
Marta slides two printouts across the desk. The live dashboard shows a sharp drop after last night's patch. The export from the game client makes it look like a regular Tuesday.
The publisher wants to know whether the holiday event is still on track. If we tell them players are leaving, they'll ask us to pull people off that work. # speaker: Marta
There are two numbers on my desk that should agree, and they don't. Tell me which one you're willing to put your name on. # speaker: Marta
* [Rebuild the cohort query from scratch. # req: analytics>=4]
    ~ gain("analytics", 1)
    -> report_deep
* [Ask the producer to move the call. # check: communication 4]
    { check_result:
        ~ rep("team", 5)
        -> report_moved
    - else:
        ~ rep("leadership", -2)
        -> report_on_time
    }
* [Check the raw event export. # cost: energy 10]
    ~ spend_energy(10)
    ~ gain("analytics", 1)
    ~ k_owned_the_bug = true
    -> report_export
* [Send the verified totals and flag the gap.]
    -> report_on_time

=== report_deep ===
The new query counts people across both platforms without counting any of them twice.
-> afternoon

=== report_moved ===
The producer gives you a half hour. You use it to call the person who wrote the tracking spec.
-> afternoon

=== report_on_time ===
The call goes ahead. The report separates what you can verify from what the team still needs to explain.
-> afternoon

=== report_export ===
An old event key is still firing on one platform. You attach the two affected cohorts to the report.
-> afternoon

=== afternoon ===
Marta pulls the report closer. You watch her circle the sentence about what the team still needs to confirm. The dashboard number ends up in the appendix.
Leave the query with me. If they ask where the numbers came from, I'd like to show them while we're still on the call. # speaker: Marta
I'll use that in the call. Tomorrow, show me how we can catch this before the morning report. # speaker: Marta # show: marta pleased left # toast: Report delivered
You watch the publisher call come and go. By the time Marta returns the draft, the office lights have dimmed. # bg: openspace_night # hide: marta
At the end of the day, the morning's chart is still open on your second monitor. You add a line to the team notes explaining which clients the count covers.
A couple of us are heading out for karaoke. I've already put my name down for a song I can't sing. # speaker: Ollie # show: ollie neutral right
Ollie waits by the lift while you shut your laptop. The team chat already has half a dozen song suggestions, all from people who claim they're only coming to watch.
You have the evening free. # evening
* [Study the event schema. # icon: study] -> study_night
* [Go home and rest. # icon: rest] -> rest_night
* [Join Ollie for karaoke. # icon: social] -> karaoke_night

=== study_night ===
~ gain("technical", 1)
~ spend_energy(5)
You trace two events back to the same client handler. Before you close the laptop, you leave yourself a note for tomorrow. # hide: all
-> morning

=== rest_night ===
~ rest(15)
You leave your laptop in its bag and let the morning report wait until morning. # hide: all
-> morning

=== karaoke_night ===
~ karaoke_with_ollie = true
~ rel("ollie", 1)
The bar is down a flight of stairs. By the time you get there, Ollie has put a glass of water beside the second microphone and talked the host into giving you an extra verse.
Ollie misses the opening cue and laughs through the rest of the song. Next time around, you both come in early. # show: ollie pleased right # evening
* {romance_enabled} [Ask Ollie out for coffee, just the two of you. # romance # icon: romance]
    ~ rom_ollie = 1
    At the door, you wait for the others to head for the tram. Ollie pulls out a phone and opens the map to find a café near the studio.
    I'd like that. How about Saturday? # speaker: Ollie
    -> morning
* [Thank Ollie for the invitation.]
    You help Ollie collect the jackets from the back of the booth. The host has already started clearing glasses, but someone at the bar is still humming your song.
    Anytime. Next week, you're picking the song. # speaker: Ollie
    -> morning

=== morning ===
~ day = day + 1
You return to a quieter office. There is already a note on the report. # bg: openspace_day # hide: all
{ karaoke_with_ollie:
    I found the person who owns that event. Turns out she was at karaoke last night. I'll introduce you. # speaker: Ollie # show: ollie neutral right # event: karaoke_followup
}
Marta's note asks for the query and a short explanation of the discrepancy. You send both to the team channel, where the person on tomorrow's shift can find them.
At lunch you take a copy of the one-page report with you. In the margin beside the chart, you write down what would make you change your mind about yesterday's drop.
Your mentor Lev has taken the corner table at the café. He pulls an empty chair out with his foot. # bg: cafe_lev # hide: all
Lev reads the first paragraph aloud and stops at the date. He asks how you'd explain the same chart to the person who ran the release. # show: lev neutral center
You tell him which parts of the report you could check before the call and where you'd asked someone else to take a look. He turns the page back to the notes in the margin.
Once you've found what you can stand behind, say it plainly. Then give someone a way to check your work. # lev # speaker: Lev # show: lev neutral center
Before he leaves, Lev asks you to send the report to a teammate with the query attached. If they can reproduce the result tomorrow morning, you'll know the handoff worked. # lev # speaker: Lev
You write down one thing to try on your next shift. # hide: lev
~ end_episode()
The first shift is in the books. # chapter_end: 0
-> END
