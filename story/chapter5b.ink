// Chapter 5 - Your Own Company, part B: episodes 5.5-5.9, launch, the ending and the epilogue.

=== chapter5b ===
-> ep_5_5

// ------------------------------------------------------------------
// 5.5 "One more month on combat" - prototype to production
// ------------------------------------------------------------------
= ep_5_5
~ episode = "5.5"
~ runway = runway - 1
# bg: indie_loft
September. The game has a storm, a girl and a lighthouse. It also has a harpoon fight with sea creatures, and the harpoon fight is not fun yet.
{
- joined_ollie:
    # show: ollie worried center
    One more month on combat. I know what's wrong - the harpoon has no weight. One month and it'll feel like a harpoon. # speaker: Ollie
- k_kostya == "goals" || k_kostya == "extend":
    # show: kostya worried center
    Kostya joined in spring as a contractor - a whale under a boat, he said, was always his dream. Now he wants one more month on the harpoon fight.
    The harpoon has no weight. One month and it'll feel right. I promise. # speaker: Kostya
- else:
    # show: sam worried center
    Your contract designer wants one more month on the harpoon fight. Sam translates the playtests into numbers: half the testers quit in the first fight.
}
One more month costs a month of runway. You have {runway} left. Production can't start until combat is locked.
{lev_hint: You remember Lev's knight: the only piece that doesn't go straight.}
* [Give it exactly one month, with a test that decides: if playtesters don't finish the first fight, combat is cut. #icon: work]
    ~ last_pick = "month"
    ~ k_combat = "cb_month"
    ~ runway = runway - 1
    The month is tense and specific. On day twenty-eight eight out of ten testers finish the first fight, and three of them do it twice for fun.
    ~ rep("players", 4)
    ~ gain("organisation", 1)
* [Cut combat. It's a game about a storm and a lighthouse. Lean into that. #icon: work]
    ~ last_pick = "cut"
    ~ k_combat = "cb_cut"
    The harpoon goes into a folder called "someday". Without it the game is shorter, stranger and very calm. Testers call it "the one where I didn't have to fight anything", and mean it kindly.
    ~ rep("players", 2)
    ~ gain("business", 1)
    {joined_ollie || k_kostya == "goals" || k_kostya == "extend": The person who built the harpoon takes it hard for a week.}
* [Lock combat as it is and go to production. It's good enough. #icon: work]
    ~ last_pick = "lock"
    ~ k_combat = "cb_lock"
    Production starts on time. Every review of the beta mentions the harpoon. None of them kindly.
    ~ rep("players", -4)
    ~ runway = runway + 1
-
# hide: all
# show: lev neutral center
{
- last_pick == "month":
    You didn't give "one more month". You bought one month with a test at the end. That's the difference between hope and a plan. # speaker: Lev #lev
- last_pick == "cut":
    Cutting the thing you can't make good is a skill most studios learn too late. The game is what remains. # speaker: Lev #lev
- else:
    "Good enough" is a decision about your players, made on their behalf. They usually disagree. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_6

// ------------------------------------------------------------------
// 5.6 "Statues due tomorrow" - quality vs deadline
// ------------------------------------------------------------------
= ep_5_6
~ episode = "5.6"
~ runway = runway - 1
# bg: merch_warehouse
# show: mira worried center
October. {k_mira_deal == "md_negotiated" || k_mira_deal == "md_accept": Mira's idea was a collector's edition - four hundred statues of the lighthouse keeper's daughter for the early backers.|Teo's idea - or yours, nobody remembers - was a collector's edition - four hundred statues of the lighthouse keeper's daughter for the early backers.}
They're due to ship tomorrow. You open the first box at the warehouse. The girl's face is painted half a centimetre to the left. On some of them, much more.
{
- k_mira_deal == "md_negotiated" || k_mira_deal == "md_accept":
    The factory says a repaint takes six weeks. Backers were promised October. Half the internet watches indie collector's editions for exactly this. # speaker: Mira
- else:
    Mira, whom you didn't sign with, happened to be at the same warehouse. She looks at the box and lowers her glasses. "Six weeks for a repaint. Backers were promised October. Good luck."
}
* [Delay shipping six weeks, show backers a photo of the defect, offer a refund to anyone who wants one. #icon: work]
    ~ last_pick = "delay"
    ~ k_statues = "st_delay"
    ~ runway = runway - 1
    You write the update yourself, with the worst photo first. Eleven backers ask for refunds. Four hundred and twelve comments say "thank you for telling us".
    ~ rep("players", 6)
    ~ rel("mira", 1)
    ~ gain("communication", 1)
* [Ship the good ones now, repaint the bad ones and send them later, with a free art book as an apology. #cost: energy 15 #icon: work]
    ~ last_pick = "sort"
    ~ k_statues = "st_sort"
    ~ spend_energy(15)
    Two days in the warehouse with a lamp and a magnifier. Two hundred and sixty statues are fine. The rest go back to the factory. The art book costs more than you expected and is loved more than the statues.
    ~ rep("players", 4)
    ~ runway = runway - 1
    ~ gain("organisation", 1)
* [Ship everything tomorrow. Most people won't look that closely. #icon: work]
    ~ last_pick = "ship"
    ~ k_statues = "st_ship"
    Most people look exactly that closely. The first unboxing video has a million views and a freeze-frame on the face.
    ~ rep("players", -7)
    ~ rel("mira", -1)
-
# hide: all
# show: lev neutral center
{
- last_pick == "delay":
    You told the truth with a photo, not an adjective. Backers forgive late. They never forgive "we hoped you wouldn't notice". # speaker: Lev #lev
- last_pick == "sort":
    You did the boring, careful thing with your own hands. That's what a founder is for, mostly. # speaker: Lev #lev
- else:
    The face was half a centimetre to the left. The decision was further off than that. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_7

// ------------------------------------------------------------------
// 5.7 "Players pay for results" - the senior hire and process
// ------------------------------------------------------------------
= ep_5_7
~ episode = "5.7"
# bg: indie_loft
{took_anton: Anton insisted on "one grown-up".|You decided you needed one grown-up.} The studio hires its first senior from a big AAA studio: Pavlo, producer, twenty years, a calendar that has calendars inside it.
In his second week Pavlo presents a plan: time tracking on every laptop, daily hours reports, a weekly "productivity ranking".
"Players pay for results, not effort. But I need to see the effort to predict the results."
That's what Pavlo says. You notice you've repeated it in your own voice, which is how you know it's a good line and a bad idea.
{
- joined_ollie:
    Ollie has already said he'll "install the tracker on a laptop that runs only the tracker".
- joined_dana:
    Dana says nothing, which is how you know she's furious.
- else:
    The team says nothing. In a team of {team_size()}, nothing is very loud.
}
{k_mirror == "mr_public": You remember reading the worst survey comments out loud. You promised yourself never to build that kind of place.}
* [Keep Pavlo, drop the tracker. Ask him for one thing instead: a weekly demo of what works, to everyone. #icon: work]
    ~ last_pick = "demo"
    ~ k_process = "pr_demo"
    Pavlo is offended for three days and then builds the best Friday demo anyone has seen. People start finishing things on Thursdays so they have something to show.
    ~ rep("team", 6)
    ~ gain("leadership", 1)
* [Try the tracker for one month, on the condition that the data is used only for planning, never for ranking. #icon: work]
    ~ last_pick = "trial"
    ~ k_process = "pr_trial"
    The tracker works. The planning gets better. In the third week someone finds the ranking anyway - in Pavlo's personal spreadsheet.
    ~ rep("team", -3)
    ~ gain("organisation", 1)
* [Let Pavlo do it his way. You hired a grown-up to be one. #icon: work]
    ~ last_pick = "pavlo"
    ~ k_process = "pr_pavlo"
    {took_anton: Anton loves the weekly ranking. He asks for it every Monday.}
    Within two months two of your best people are interviewing elsewhere. One of them tells you why in a very polite email.
    ~ rep("team", -8)
    ~ rep("leadership_rep", 3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "demo":
    You kept the grown-up and threw out his habit. Measure what you make, not how long you sit. # speaker: Lev #lev
- last_pick == "trial":
    Data collected "only for planning" always finds its way into a ranking. That's what data is like. Decide what you collect, not only how you use it. # speaker: Lev #lev
- else:
    You built Kettlefish's worst habit into a company of {team_size()}. Small companies copy faster. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_8

// ------------------------------------------------------------------
// 5.8 "You promised" - promises to early hires
// ------------------------------------------------------------------
= ep_5_8
~ episode = "5.8"
~ runway = runway - 1
# bg: indie_loft_night
{
- joined_dana:
    # show: dana neutral center
    November. Dana stays after everyone leaves and closes the laptop on your desk.
- joined_ollie:
    # show: ollie neutral center
    November. Ollie stays after everyone leaves and closes the laptop on your desk.
- joined_sam:
    # show: sam neutral center
    November. Sam stays after everyone leaves and closes the laptop on your desk.
- joined_ira:
    # show: ira neutral center
    November. Ira stays after everyone leaves and closes the laptop on your desk.
- joined_teo:
    # show: teo neutral center
    November. Teo stays after everyone leaves and closes the laptop on your desk.
- else:
    November. One of the two engineers from the job board stays after everyone leaves.
}
"In February you said: when we raise money, early people get a real share and a real salary. You've raised money. Nothing has changed."
That's what they say, almost word for word. You remember saying it. You remember meaning it.
{took_anton: Anton's term sheet says any new equity needs board approval. Anton is the board.}
There's money for {runway} months.
* [Do it now: a written option grant for every early person and salaries to market rate. The runway gets shorter. #icon: work]
    ~ last_pick = "honour"
    ~ k_promise = "pm_honour"
    ~ runway = runway - 2
    {took_anton: You call Anton. He objects for twenty minutes and approves in the twenty-first. "Founders who keep promises keep teams. Fine."}
    The grants are signed on a Friday. Nobody celebrates loudly. On Monday everybody comes in early.
    ~ rep("team", 8)
* [Put a date in writing: the grants on launch day, the salaries in January. #icon: work]
    ~ last_pick = "date"
    ~ k_promise = "pm_date"
    It's not what they wanted. It's a date, on paper, with your signature. They take it.
    ~ rep("team", 2)
* [Not now. Survival first. They'll understand. #icon: work]
    ~ last_pick = "later"
    ~ k_promise = "pm_later"
    They understand. They also update their CVs, quietly, the same week.
    ~ rep("team", -7)
    ~ runway = runway + 1
-
# hide: all
# show: lev neutral center
{
- last_pick == "honour":
    A promise kept when it's expensive is the only kind that counts. You just bought your team. # speaker: Lev #lev
- last_pick == "date":
    A late promise with a date is better than an on-time promise without one. Keep this date, whatever happens. # speaker: Lev #lev
- else:
    "They'll understand" is what founders say just before people stop believing them. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_9

// ------------------------------------------------------------------
// 5.9 "Two raises or one" - fairness
// ------------------------------------------------------------------
= ep_5_9
~ episode = "5.9"
~ runway = runway - 1
# bg: indie_loft
December. The budget for next year has room for one raise. Two people deserve one.
{joined_dana && joined_ollie: Dana, who kept the schedule alive, and Ollie, who kept the build alive.|The person who kept the schedule alive, and the person who kept the build alive.}
Both of them know there's one. Both of them know the other one deserves it too.
{k_self_review == "inflate": You remember giving yourself a five in your first self-review. You think about that a lot more these days.}
* [Split it in half and explain the maths to both of them, openly. #icon: social]
    ~ last_pick = "split"
    ~ k_raise = "rs_split"
    Half a raise each. Both are a little disappointed and fully informed. In January they compare notes and find nothing to be angry about.
    ~ rep("team", 3)
    ~ gain("communication", 1)
* [Give it to one, tell the other why, and when they'll get theirs - with a date. #icon: work]
    ~ last_pick = "one"
    ~ k_raise = "rs_one"
    The conversation with the second person is the hardest of the year. They leave the room angry and come back an hour later with one question: "Is the date real?" It is.
    ~ rep("team", 1)
    ~ gain("leadership", 1)
* [Give both raises and cut your own salary to pay for it. #cost: energy 10 #icon: work]
    ~ last_pick = "both"
    ~ k_raise = "rs_both"
    ~ spend_energy(10)
    ~ strain(5)
    Both get the full raise. Nobody knows where the money came from until Dana - or whoever does the budget - notices your salary line in March.
    ~ rep("team", 5)
    ~ runway = runway - 1
-
# hide: all
# show: lev neutral center
{
- last_pick == "split":
    Fair and open beats generous and secret. People can live with half if they can see the whole. # speaker: Lev #lev
- last_pick == "one":
    You chose, and you gave the other a date. Choosing is the job. The date is the kindness. # speaker: Lev #lev
- else:
    Generous. Also a habit that ends when your rent does. Founders who pay for everything themselves eventually pay with the company. # speaker: Lev #lev
}
~ end_episode()
-> launch

// ------------------------------------------------------------------
// Launch and the offer
// ------------------------------------------------------------------
= launch
~ runway = runway - 2
# bg: indie_loft_night
# hide: all
February. Launch day. {team_size()} people in the loft, a cake shaped like a lighthouse, and a store page that refreshes every eleven seconds because Teo, or someone like Teo, wrote a script.
{
- players >= 60:
    By midnight the reviews say "Very Positive". The storm level gets clipped and shared until morning.
    ~ runway = runway + 6
- players >= 40:
    By midnight the reviews say "Mostly Positive". People love the storm and argue about everything else.
    ~ runway = runway + 3
- else:
    By midnight the reviews say "Mixed". The things players hate are the things you remember deciding.
}
{k_crates == "cr_full": A third of the negative reviews are about the crates.}
{k_statues == "st_delay" || k_statues == "st_sort": One backer posts a photo of a repaired statue next to the game. Caption: "they told us the truth".}
Two weeks later an email arrives from Halvard Interactive. It's from Helen.
# show: helen neutral center pose=pen_tap
We'd like to acquire {studio_name}. The studio stays in Kyiv, the team keeps their jobs, you become a studio head inside Halvard. The number is in the attachment. It's a good number. # speaker: Helen
{rel_helen >= 3: I remember the appendix in January three years ago. I want people who read contracts. # speaker: Helen}
* [Sell. The team is safe, the money is real, and you've done the hardest part. #icon: work]
    ~ sold_studio = true
    You sign in March. The loft gets a Halvard logo on the door and a much better radiator.
* [Say no. You didn't leave a big company to join a bigger one. #icon: work]
    Helen isn't surprised. "The offer is open for a year. They usually call back." # speaker: Helen
-
# hide: all
-> ending

// ------------------------------------------------------------------
// The ending: decided by energy, runway, the team and the sale
// ------------------------------------------------------------------
= ending
{
- burnout >= 50 || energy < 20 || (burned_out_ch4 && burnout >= 30):
    -> ending_burnout
- (runway <= 0 || team < 35) && not sold_studio:
    -> ending_return
- sold_studio && team < 50:
    -> ending_mercenary
- else:
    -> ending_builder
}

= ending_builder
~ ending_id = "builder"
# title: The Builder
# bg: indie_loft
{sold_studio: A year later {studio_name} is the smallest and happiest studio inside Halvard. Helen visits twice and leaves both times with a printed build she didn't ask for.|A year later {studio_name} has eleven people, a second game in prototype and a radiator for every desk.}
{joined_dana || joined_ollie || joined_sam || joined_ira || joined_teo: The people who came with you are still here. That's the only metric you check every week.}
{romance_enabled && moved_in: At home there are two mugs, two keys and one rule: whoever mentions work washes the dishes. You both still wash dishes.}
-> epilogue

= ending_burnout
~ ending_id = "burnout"
# title: The Burnout
# bg: home_blackout
In April you stop. Not the studio - you. The doctor uses a word you've avoided for four years.
{team_size() >= 3: The team keeps the studio running for six months while you're away. They do it well. That helps, and it doesn't.|The studio goes quiet while you're away. When you come back, there isn't much left to come back to.}
{romance_enabled && moved_in: Someone at home makes you soup every day for a month and never once says "I told you so".}
-> epilogue

= ending_mercenary
~ ending_id = "mercenary"
# title: The Mercenary
# bg: investor_office
The sale makes you rich by Kyiv standards and comfortable by anyone's. Anton sends a case of wine and a photo of himself with the cheque.
By summer the loft has new people in it. The ones who came with you left one by one, each with a polite email. Halvard calls it "integration".
You have a good title and an empty calendar on Fridays.
-> epilogue

= ending_return
~ ending_id = "return"
# title: The Return
# bg: marta_office
{
- runway <= 0:
    In May the money runs out a week before the next payment. You close {studio_name} properly: every salary paid, every backer refunded, every laptop returned.
- else:
    By May the people who built the game have left, one polite email at a time. A studio is its people. You close {studio_name} properly: every salary paid, every laptop returned.
}
# show: marta neutral center outfit=weekend pose=tote
Two weeks later Marta - now CEO of Kettlefish - invites you for coffee.
I need a COO who has run out of money once. They're the only ones who respect it. # speaker: Marta
# hide: all
-> epilogue

// ------------------------------------------------------------------
// Epilogue with Lev
// ------------------------------------------------------------------
= epilogue
# bg: cafe_lev_night
# show: lev neutral center
Lev's café, late. The napkin with "{studio_name}" is still pinned above the bar{ending_id == "return":, even now}.
So. Five chapters. An analyst who asked one more question, and then a lot more. What did all of it teach you? # speaker: Lev
{k_kickback == "kb_quiet": There's one decision you still don't talk about. You know the one. Carry it carefully - it's yours. # speaker: Lev #lev}
{k_crates == "cr_direct": You kept the casino out of a game about a girl and a storm. That's going to age well. # speaker: Lev #lev}
{k_promise == "pm_honour": You kept an expensive promise. The people who were there will tell that story for twenty years. # speaker: Lev #lev}
{
- ending_id == "builder":
    # show: lev pleased center
    You built something that holds people, not just a game. I made a company once. I never made that. # speaker: Lev #lev
- ending_id == "burnout":
    # show: lev worried center
    You gave it everything, including the part that wasn't yours to give. Rest. Then decide how much you're going to give next time. # speaker: Lev #lev
- ending_id == "mercenary":
    You won. Now ask yourself what you won. Money is a fine answer. Just make sure it's the answer you wanted. # speaker: Lev #lev
- else:
    You lost a company and kept your name. That's the rarer of the two. # speaker: Lev #lev
}
# show: lev pleased center
To you. # speaker: Lev
# hide: all
# chapter_end: 5
The first season of Kettlefish is over.
# title: The End of Season 1
Thank you for playing Kettlefish from the first stand-up to your own studio.
-> END
