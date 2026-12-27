// Chapter 5 - Your Own Company, part A: leaving Kettlefish, episodes 5.1-5.4, the seed round and the evening.
// runway = months of money left. It decides one of the endings in part B.

=== chapter5 ===
~ chapter = 5
# title: Chapter 5 - Your Own Company
January. You've drafted the letter four times. The fifth version is two sentences long.
# bg: marta_office
# show: marta neutral center
Marta reads it, then reads it again, as if a third sentence might appear.
{
- burned_out_ch4:
    I'm glad. Honestly. I saw you hit the wall in December. Go build something where the walls are yours. # speaker: Marta
- rel_marta >= 3:
    I knew this was coming the day you cut your own project for the company. People like that eventually want a company of their own. # speaker: Marta
- else:
    I'd like to say I'm surprised. Go. And if it doesn't work, my door is open - don't be too proud to use it. # speaker: Marta
}
# hide: all
# bg: cafe_lev
# show: lev pleased center
{
- lev_offer:
    Lev keeps his word. He puts an envelope on the chess board: enough money for six months, and a note in his handwriting - "For mistakes. Make new ones." With your savings, that's a year.
    ~ runway = 12
    ~ rel("lev", 1)
- else:
    You put in your savings. Lev, without being asked, adds a smaller envelope. "Not an investment. A loan with no date."
    ~ runway = 8
}
Every company needs a name. Lev insists you choose it here, at his table, "so you remember where it started".
* [Off By One - after the pub quiz team that always lost by one point.]
    ~ studio_name = "Off By One"
* [Lowtide - a quiet game about the sea, made by a quiet studio.]
    ~ studio_name = "Lowtide"
* [Three Questions - because that's how every good answer starts.]
    ~ studio_name = "Three Questions"
-
~ role = "Studio Founder"
Lev writes "{studio_name}" on a napkin and pins it above the bar.
~ energy = MAX(energy, 75)
~ recover(15)
# hide: all
-> ep_5_1

// ------------------------------------------------------------------
// 5.1 "Who comes with you" - all relationships pay off
// ------------------------------------------------------------------
= ep_5_1
~ episode = "5.1"
# bg: indie_loft
A loft above a print shop on Podil. Six desks, one radiator that works, a window onto the river. Money for {runway} months.
You can afford two people from the start. You know exactly whom you'd want.
~ invites = 0
-> invite_round

= invite_round
{invites == 1: One more chair.}
* {not asked_dana} [Ask Dana to run production.]
    ~ asked_dana = true
    ~ invites = invites + 1
    # show: dana neutral center
    {
    - k_dana_sprint == "ds_demote":
        # show: dana angry center
        You took my team away a year ago. Now you want me to build yours? # speaker: Dana
        She says no. Kindly, which is worse.
    - rel_dana >= 2 || (romance_enabled && rom_dana >= 3):
        # show: dana pleased center
        {
        - romance_enabled && rom_dana >= 3:
            We share a fridge. We might as well share a company. But I want it in writing that I outrank you on schedules. # speaker: Dana
        - else:
            I've waited three years for someone to ask me to build something from zero. Yes. # speaker: Dana
        }
        ~ joined_dana = true
        ~ rep("team", 5)
    - else:
        She thinks about it for a week and stays at Kettlefish. "Ask me again in a year, when you're real."
    }
    -> invite_next
* {not asked_ollie} [Ask Ollie to build the tech.]
    ~ asked_ollie = true
    ~ invites = invites + 1
    # show: ollie neutral center
    {
    - rel_ollie >= 2 || (romance_enabled && rom_ollie >= 3):
        # show: ollie pleased center outfit=weekend pose=cap
        A new engine, no legacy, no Viktor? I'd do it for half the money. Don't tell anyone I said that. Pay me the whole money. # speaker: Ollie
        ~ joined_ollie = true
        ~ rep("team", 5)
    - else:
        Ollie says he likes "big servers and boring salaries". He offers to review your architecture on weekends, for free, which from Ollie is a love letter.
        ~ ollie_weekends = true
    }
    -> invite_next
* {not asked_sam} [Ask Sam to do data and QA.]
    ~ asked_sam = true
    ~ invites = invites + 1
    # show: sam neutral center
    {
    - sam_stays && rel_sam >= 2:
        # show: sam pleased center outfit=weekend pose=gaming
        I was hoping you'd ask. I already have a list of three questions for the first build. # speaker: Sam
        ~ joined_sam = true
        ~ rep("team", 5)
    - k_sam_offer == "so_blessing":
        He calls from Warsaw. "I learned a lot here. I think I'm ready to come home and teach it." He moves back in March.
        ~ joined_sam = true
        ~ rep("team", 5)
    - else:
        {sam_stays: Sam says he can't risk it - he's just signed a lease.|Sam is happy in Warsaw. He sends you a list of three questions for the first build anyway.}
    }
    -> invite_next
* {not asked_teo && (rel_teo >= 3 || (romance_enabled && rom_teo >= 3))} [Ask Teo to talk to the players.]
    ~ asked_teo = true
    ~ invites = invites + 1
    # show: teo pleased center outfit=weekend pose=rubbing_neck
    Something smaller, where I can see their faces. I told you that on a roof. You remembered. # speaker: Teo
    ~ joined_teo = true
    ~ rep("players", 5)
    ~ rep("team", 3)
    -> invite_next
* {not asked_ira && rel_ira >= 2} [Ask Ira to build the servers.]
    ~ asked_ira = true
    ~ invites = invites + 1
    # show: ira pleased center
    You asked how I was when nobody else did. Yes. And I'm writing the wiki from day one. # speaker: Ira
    ~ joined_ira = true
    ~ rep("team", 5)
    -> invite_next
* [Hire strangers through a job board. Cheaper, no history. #last]
    ~ invites = 2
    ~ hired_strangers = true
    Two good engineers from the job board. They're fine. They don't know you, and you don't know them yet.
    ~ rep("team", -3)
    -> invite_next

= invite_next
# hide: all
{invites < 2:
    -> invite_round
}
{
- joined_dana || joined_ollie || joined_sam || joined_teo || joined_ira:
    By February there are {team_size()} people in the loft, including you. Somebody buys a second radiator.
- else:
    By February it's you and two strangers. The loft is very quiet.
}
# show: lev neutral center
{
- team_size() >= 3:
    The people who come with you are your real reference. Everything else is a CV. # speaker: Lev #lev
- else:
    Nobody came. That's information, not a verdict. Ask yourself what they saw that you didn't. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_2

// ------------------------------------------------------------------
// 5.2 "Forty percent off" - the publisher deal
// ------------------------------------------------------------------
= ep_5_2
~ episode = "5.2"
~ runway = runway - 2
# bg: publisher_office
# show: mira neutral center
April. Your prototype is a small sailing game about a lighthouse keeper's daughter. It has no name yet and one very good storm.
Mira Kaplan runs a small publisher from Kraków: twelve games, three hits, no flops she admits to. She lowers her red glasses to look at you over them.
I like the storm. I'll fund six months of development and do marketing. In return: forty percent of revenue, and we launch at nine ninety-nine with forty percent off in the first week. # speaker: Mira
Nine ninety-nine minus forty percent is less than a sandwich in Kyiv. # speaker: You
Cheap games get wishlisted, discounted games get bought. I've done this twelve times. # speaker: Mira
{joined_teo: Teo whispers: "She's right about the wishlists. She's wrong about the price. Both can be true."}
* [Take the deal, but negotiate: nineteen ninety-nine, a twenty percent launch discount, and forty percent for Mira only until her money is paid back. #check: business 6 #icon: work]
    ~ check_used = true
    ~ last_pick = "negotiate"
    {check_result:
        ~ k_mira_deal = "md_negotiated"
        # show: mira pleased center
        Mira listens, writes three numbers on her coffee cup, and crosses one out.
        Nineteen ninety-nine and twenty percent. Forty percent until recoup, then twenty-five. You're annoying. I like annoying founders - they ship. # speaker: Mira
        ~ runway = runway + 6
        ~ rep("publisher", 8)
        ~ rel("mira", 2)
        ~ gain("business", 1)
    - else:
        ~ k_mira_deal = "md_lost"
        # show: mira worried center
        You push one number too many. Mira puts her glasses back on.
        I'll fund someone who wants a partner, not an opponent. Call me when you've shipped something. # speaker: Mira
        ~ rel("mira", -2)
        ~ strain(5)
    }
* [Accept her terms as they are. She knows the market. #icon: work]
    ~ last_pick = "accept"
    ~ k_mira_deal = "md_accept"
    # show: mira pleased center
    Mira shakes your hand like she's closing a car door.
    You'll thank me in launch week. # speaker: Mira
    ~ runway = runway + 6
    ~ rep("publisher", 5)
    ~ rel("mira", 1)
    ~ low_price = true
* [Say no. Self-publish and keep all the revenue - and all the risk. #icon: work]
    ~ last_pick = "self"
    ~ k_mira_deal = "md_self"
    # show: mira neutral center
    Brave. Call me if the storm needs an audience. # speaker: Mira
    You walk home doing the maths. Without her money, the loft lasts until autumn.
    ~ rep("team", 2)
    ~ self_published = true
-
# hide: all
# show: lev neutral center
{
- k_mira_deal == "md_negotiated":
    You haggled with her, and she still likes you. A publisher. In all my years I managed that once. # speaker: Lev #lev
- k_mira_deal == "md_lost":
    There's a moment when negotiation turns into proving a point. You found it. Next time, stop one number earlier. # speaker: Lev #lev
- k_mira_deal == "md_accept":
    She's done this twelve times, and you've done it never. I'd have signed too. Just don't tell yourself later that you had no choice. # speaker: Lev #lev
- else:
    Independence is expensive. Make sure you're buying freedom, not just pride. # speaker: Lev #lev
}
~ end_episode()
-> ep_5_3

// ------------------------------------------------------------------
// 5.3 "A thank-you for the referral" - kickback
// ------------------------------------------------------------------
= ep_5_3
~ episode = "5.3"
~ runway = runway - 1
# bg: indie_loft
May. You need an outsourced art studio for the backgrounds: three offers, all decent.
The second one is cheapest by a little and best by a little. After the call its owner writes to your personal email.
"If you choose us, our partner programme pays you ten percent of the contract personally. It's standard in the industry. Just a thank-you."
You read it out loud to yourself, in an empty loft, to hear how it sounds. It sounds like what it is.
{joined_dana: Dana is in the next room, doing the budget. Ten percent of this contract is exactly the hole in it.}
* [Choose them on merit, decline the thank-you in writing, and ask for the ten percent off the contract instead. #icon: work]
    ~ last_pick = "discount"
    ~ k_kickback = "kb_discount"
    They agree within an hour - the "thank-you" was always just margin. The contract is ten percent cheaper, and your team sees the email thread, because you forward it.
    ~ runway = runway + 1
    ~ rep("team", 4)
    ~ gain("business", 1)
* [Take the money and put it into the company account. Nobody loses. #icon: work]
    ~ last_pick = "company"
    ~ k_kickback = "kb_company"
    It goes into the company account with a note: "art vendor rebate". Two months later Anton's due diligence finds the note and asks what kind of rebate goes to a personal email first.
    ~ runway = runway + 1
    ~ rep("leadership_rep", -3)
* [Take it quietly. You've been living on half a salary for five months. #icon: social]
    ~ last_pick = "quiet"
    ~ k_kickback = "kb_quiet"
    The money arrives on a Friday. You pay your rent with it. On Monday you choose the vendor, and for the first time in your career you don't want anyone to ask why.
    ~ took_kickback = true
    ~ strain(10)
-
# hide: all
# show: lev neutral center
{
- last_pick == "discount":
    They offered you a bribe, and you came back with a discount. And you forwarded the whole thread? Your people will tell that story to every new hire. # speaker: Lev #lev
- last_pick == "company":
    The money ended up clean, the road it took didn't. In a small company, the road is what people remember. # speaker: Lev #lev
- else:
    It's not about the money. It's that from now on, one decision in your company was made for you, not for it. You'll know which one. # speaker: Lev #lev
}
~ end_episode()
-> seed_round

// ------------------------------------------------------------------
// The seed round
// ------------------------------------------------------------------
= seed_round
~ runway = runway - 1
# bg: investor_office
# show: anton neutral center
June. Anton Shevchuk invests in games the way other people buy watches: carefully, and to be seen with them. He gestures with an open palm as if the deal were already on the table.
I've played your storm. I want in. Eight months of money, a board seat, and a quarterly call. # speaker: Anton
{k_kickback == "kb_company": He has a printout of your accounts. One line is circled: "art vendor rebate". He folds the page so that the circle stays on top.}
{k_mira_deal == "md_lost" || self_published: Without a publisher, his money is the difference between a game and a very good prototype.}
* [Take Anton's money. Eight more months is eight more months. #icon: work]
    ~ took_anton = true
    ~ runway = runway + 8
    # show: anton pleased center
    Welcome to the portfolio. I'll be in touch about monetisation. # speaker: Anton
    ~ rel("anton", 1)
* [Thank him and say no. You'd rather be small and answer to nobody. #icon: work]
    # show: anton worried center
    Brave. I'll keep watching. If you change your mind, the offer has a short shelf life. # speaker: Anton
    ~ rep("team", 2)
-
# hide: all
-> ep_5_4

// ------------------------------------------------------------------
// 5.4 "Mystery crates" - monetisation and compliance
// ------------------------------------------------------------------
= ep_5_4
~ episode = "5.4"
~ runway = runway - 1
# bg: indie_loft
# show: anton neutral center
{
- took_anton:
    July. The quarterly call is with Anton in person, in your loft, in a suit that costs a desk.
    Your game is beautiful and will make no money. Add mystery crates. Paid, random cosmetics. Every successful indie does it now. # speaker: Anton
- else:
    July. Anton comes back, uninvited, with a bottle of wine and a new offer.
    I'll invest after all. One condition: mystery crates. Paid, random cosmetics. That's where the money is. # speaker: Anton
}
{joined_sam: Sam has already found the problem: paid random crates count as gambling in two of your target countries, and one console store requires published odds.}
{k_dupe == "dupe_quiet": You remember how players reacted to silent changes in Driftline. Crates are not silent. They're the loudest thing a game can do.}
* [No crates. Sell cosmetics directly at fixed prices, and a cheap expansion later. #icon: work]
    ~ last_pick = "direct"
    ~ k_crates = "cr_direct"
    {
    - took_anton:
        # show: anton angry center
        You're leaving money on the table. # speaker: Anton
        I'm leaving players at the table. # speaker: You
        He writes "founder risk" in his notes. You see him do it.
        ~ rel("anton", -2)
    - else:
        Anton shrugs, finishes his wine and leaves the bottle. "When you're out of money, call."
    }
    ~ rep("players", 6)
    ~ rep("team", 2)
* [Crates with published odds, no crates in the countries where they're gambling, and a pity timer. #icon: work]
    ~ last_pick = "careful"
    ~ k_crates = "cr_careful"
    # show: anton pleased center
    Compliance and money. I can work with careful. # speaker: Anton
    {not took_anton:
        He invests the same week, on smaller terms. "For a careful founder, a careful cheque."
        ~ took_anton = true
        ~ runway = runway + 6
    }
    ~ runway = runway + 2
    ~ rep("players", -2)
    ~ gain("business", 1)
* [Crates the way Anton wants: random, everywhere, no odds. The game must make money. #icon: work]
    ~ last_pick = "full"
    ~ k_crates = "cr_full"
    # show: anton pleased center
    {not took_anton:
        He invests the same evening.
        ~ took_anton = true
        ~ runway = runway + 8
    }
    In beta, the crates make more money than the rest of the game together. A Belgian player writes to a regulator. A YouTuber titles a video "From Kettlefish veterans - another casino".
    ~ runway = runway + 4
    ~ rep("players", -8)
    ~ rep("team", -3)
-
# hide: all
# show: lev neutral center
{
- last_pick == "direct":
    Good. I'd have been ashamed of that napkin above my bar. Now find another way to pay the salaries, and find it soon. # speaker: Lev #lev
- last_pick == "careful":
    A compromise with rules is still a compromise. But you wrote the rules down, which means you can be held to them. Good. # speaker: Lev #lev
- else:
    You took money from the players' hope, not their wallet. That money is always more expensive than it looks. # speaker: Lev #lev
}
~ end_episode()
-> evening_5a

// ------------------------------------------------------------------
// August evening
// ------------------------------------------------------------------
= evening_5a
~ runway = runway - 1
# bg: indie_loft_night
# hide: all
# evening
August. The loft at night: one lamp, the river outside, the build running on three screens. Money for {runway} months.
{
- romance_enabled && moved_in:
    A message from home: "Dinner is getting cold. So am I. Come home."
}
* {romance_enabled && moved_in} [Go home. #icon: romance]
    ~ recover(10)
    ~ motivate(10)
    # bg: partner_flat
    {
    - rom_dana >= 3:
        # show: dana pleased center outfit=evening pose=hands_on_hips
        {joined_dana: Dana has banned the word "build" at the dinner table. She uses it twice before dessert.|Dana tells you about Kettlefish's new Head of Delivery. He's "fine". She says it like a compliment to you.}
    - rom_ollie >= 3:
        # show: ollie pleased center outfit=evening pose=explaining
        Ollie cooked. It's edible. He explains the recipe like a deployment plan, and it's the best evening of the month.
    - else:
        # show: teo pleased center outfit=evening pose=pitching
        Teo has made a playlist called "for founders who forget to eat". You eat. He watches you eat, satisfied, like a successful launch.
    }
* [Stay and play the build until midnight. #icon: work #cost: energy 10]
    ~ spend_energy(10)
    ~ strain(3)
    You play the storm level twelve times. On the twelfth you understand why the second island is boring. You fix it at 1 a.m.
    ~ gain("technical", 1)
    ~ rep("players", 2)
* [Lev's café: show him the build. #icon: social]
    ~ recover(5)
    # bg: cafe_lev_night
    # show: lev pleased center outfit=evening pose=cup
    Lev plays for forty minutes without a word, both hands around a cup of tea he forgets to drink.
    The storm is good. The girl is good. The middle is long. Cut the middle. # speaker: Lev
    ~ rel("lev", 1)
    ~ rep("players", 2)
* [Sleep. #icon: rest]
    ~ rest(30)
    ~ recover(10)
    # bg: home_blackout
    You sleep for ten hours and dream about nothing at all, which is a new experience.
-
-> chapter5b

// ------------------------------------------------------------------
// How many people are in the loft (you + those who joined).
// ------------------------------------------------------------------
=== function team_size() ===
~ temp n = 1
{ joined_dana:
    ~ n = n + 1
}
{ joined_ollie:
    ~ n = n + 1
}
{ joined_sam:
    ~ n = n + 1
}
{ joined_teo:
    ~ n = n + 1
}
{ joined_ira:
    ~ n = n + 1
}
{ hired_strangers:
    ~ n = n + 2
}
~ return n
