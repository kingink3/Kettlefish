VAR karaoke_with_ollie = false

=== demo ===
Your first day on the live-ops team. # title: First shift # event: demo_start
The last of the overnight alerts disappears from the wall monitor just as you find your desk. # bg: openspace_day # show: marta neutral left
Good morning, {player_name}. I need one page on yesterday's drop in returning players before the publisher call. # speaker: Marta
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
I'll use that in the call. Tomorrow, show me how we can catch this before the morning report. # speaker: Marta # show: marta pleased left # toast: Report delivered
You watch the publisher call come and go. By the time Marta returns the draft, the office lights have dimmed. # bg: openspace_night # hide: marta
A couple of us are heading out for karaoke. I've already put my name down for a song I can't sing. # speaker: Ollie # show: ollie neutral right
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
Ollie misses the opening cue and laughs through the rest of the song. Next time around, you both come in early. # show: ollie pleased right
* {romance_enabled} [Ask Ollie out for coffee, just the two of you. # romance # icon: romance]
    ~ rom_ollie = 1
    I'd like that. How about Saturday? # speaker: Ollie
    -> morning
* [Thank Ollie for the invitation.]
    Anytime. Next week, you're picking the song. # speaker: Ollie
    -> morning

=== morning ===
~ day = day + 1
You return to a quieter office. There is already a note on the report. # bg: openspace_day # hide: all
{ karaoke_with_ollie:
    I found the person who owns that event. Turns out she was at karaoke last night. I'll introduce you. # speaker: Ollie # show: ollie neutral right # event: karaoke_followup
}
Your mentor Lev has taken the corner table at the café. He pulls an empty chair out with his foot. # bg: cafe_lev # hide: all
Once you've found what you can stand behind, say it plainly. Then give someone a way to check your work. # lev # speaker: Lev # show: lev neutral center
You write down one thing to try on your next shift. # hide: lev
~ end_episode()
The first shift is in the books. # chapter_end: 0
-> END
