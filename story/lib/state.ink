// Kettlefish - game state contract (SPEC §4).
// The engine reads these variables for the HUD and reports and writes only:
// player_name, romance_enabled, check_result, check_chance.

// --- written by the engine ---
VAR player_name = "Alex"
VAR romance_enabled = true
VAR check_result = false
VAR check_chance = 0
VAR ally_in_scene = false

// --- skills 0-10 ---
VAR analytics = 3
VAR technical = 2
VAR organisation = 2
VAR leadership = 1
VAR communication = 2
VAR empathy = 2
VAR business = 1

// --- factions 0-100 ---
VAR team = 50
VAR leadership_rep = 50
VAR publisher = 50
VAR players = 50

// --- wellbeing 0-100 ---
VAR energy = 80
VAR burnout = 0
VAR motivation = 60

// --- career ---
VAR track = "none"
VAR role = "Junior Data Analyst"
VAR chapter = 0
VAR episode = "0.1"

// --- relationships: affinity -5..+5 ---
VAR rel_marta = 0
VAR rel_dana = 0
VAR rel_helen = 0
VAR rel_rina = 0
VAR rel_viktor = 0
VAR rel_ollie = 0
VAR rel_sam = 0
VAR rel_teo = 0
VAR rel_lev = 1

// --- romance stage: 0 none, 1 spark, 2 dating, 3 partners, -1 ended ---
// Season 1 romanceable: dana, ollie, teo, rina. Not: marta, viktor, helen, lev, sam.
VAR rom_dana = 0
VAR rom_ollie = 0
VAR rom_teo = 0
VAR rom_rina = 0

// --- key flags (k_ = shown in the chapter report) ---
VAR k_clarified_brief = false
VAR k_estimates_honest = false
VAR k_owned_the_bug = false
VAR k_told_helen_truth = false
VAR k_teo_numbers = "none"
VAR k_weekend_for_ollie = false
VAR k_rated_dana = "none"
VAR k_dana_promotion_fair = false
VAR lead_live_events = "none"

// --- social flags ---
VAR went_to_quiz = false
VAR karaoke_with = "none"
VAR studied_sql = false
VAR check_used = false
VAR last_pick = ""
VAR met_sam = false
VAR went_to_meetup = false
VAR helped_sam = false
VAR viktor_first = "none"

// ------------------------------------------------------------------
// Helpers
// ------------------------------------------------------------------

=== function clamp(x, lo, hi) ===
{
- x < lo: ~ return lo
- x > hi: ~ return hi
- else: ~ return x
}

// Skill gain, halved (rounded down, min 1) when motivation is low, +1 when high.
=== function gain(ref skill, n) ===
~ temp g = n
{
- motivation < 30: ~ g = MAX(1, FLOOR(n / 2))
- motivation > 70: ~ g = n + 1
}
~ skill = clamp(skill + g, 0, 10)

=== function lose(ref skill, n) ===
~ skill = clamp(skill - n, 0, 10)

=== function rep(ref faction, n) ===
~ faction = clamp(faction + n, 0, 100)

=== function rel(ref r, n) ===
~ r = clamp(r + n, -5, 5)

=== function spend_energy(n) ===
~ energy = clamp(energy - n, 0, 100)

=== function rest(n) ===
~ energy = clamp(energy + n, 0, 100)

=== function recover(n) ===
~ burnout = clamp(burnout - n, 0, 100)

=== function strain(n) ===
~ burnout = clamp(burnout + n, 0, 100)

=== function motivate(n) ===
~ motivation = clamp(motivation + n, 0, 100)

// Call at the end of every episode.
=== function end_episode() ===
{ energy < 20:
    ~ strain(5)
}
~ ally_in_scene = false
