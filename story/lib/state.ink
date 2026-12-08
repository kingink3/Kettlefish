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
VAR rel_kostya = 0
VAR rel_ira = 0
VAR rel_anton = 0
VAR rel_mira = 0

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
VAR k_lead_live_events = "none"
// chapter 2
VAR k_ch2_start = "none"
VAR k_friend_rules = "none"
VAR k_sam_asleep = "none"
VAR k_patch = "none"
VAR k_allhands = "none"
VAR k_culprit = "none"
VAR k_standup = "none"
VAR k_kostya = "none"
VAR k_self_review = "none"
// chapter 3
VAR k_milestone = "none"
VAR k_showcase = "none"
VAR k_dupe = "none"
VAR k_ollie_bonus = "none"
VAR k_installs = "none"
VAR k_sam_memo = "none"
VAR k_wiki = "none"
VAR k_blackout = "none"
VAR k_cancel = "none"
// chapter 4
VAR k_ollie_way = "none"
VAR k_dana_sprint = "none"
VAR k_loophole = "none"
VAR k_sam_offer = "none"
VAR k_lighthouse = "none"
VAR k_netcode = "none"
VAR k_oncall = "none"
VAR k_mirror = "none"
VAR k_ai_team = "none"
// chapter 5
VAR k_mira_deal = "none"
VAR k_kickback = "none"
VAR k_crates = "none"
VAR k_combat = "none"
VAR k_statues = "none"
VAR k_process = "none"
VAR k_promise = "none"
VAR k_raise = "none"

// --- social flags ---
VAR went_to_quiz = false
VAR karaoke_with = "none"
VAR studied_sql = false
VAR check_used = false
VAR last_pick = ""
VAR met_sam = false
VAR went_to_meetup = false
VAR helped_sam = false
VAR helped_ollie = false
VAR monday_focus = "none"
VAR helen_burned = false
VAR viktor_first = "none"
VAR knows_reward_risk = false
VAR reward_bug = false
VAR bug_shipped = false
VAR studied_cert = false
VAR prepared_review = false
VAR burned_out_ch2 = false
VAR read_contract = false
VAR cowboy_culture = false
VAR sam_grows = false
VAR sam_memo_covered = false
VAR ira_quiet = false
VAR lev_hint = false
VAR burned_out_ch3 = false
VAR sam_stays = false
VAR moved_in = false
VAR thinking_small = false
VAR lev_offer_seed = false
VAR lev_offer = false
VAR mirror = "none"
VAR burned_out_ch4 = false
VAR runway = 0
VAR studio_name = "Off By One"
VAR invites = 0
VAR asked_dana = false
VAR asked_ollie = false
VAR asked_sam = false
VAR asked_teo = false
VAR asked_ira = false
VAR joined_dana = false
VAR joined_ollie = false
VAR joined_sam = false
VAR joined_teo = false
VAR joined_ira = false
VAR hired_strangers = false
VAR ollie_weekends = false
VAR low_price = false
VAR self_published = false
VAR took_kickback = false
VAR took_anton = false
VAR sold_studio = false
VAR ending_id = "none"
// --- engine HUD extras (not used by Season 1 story yet) ---
VAR day = 1
VAR rom_marta = 0
VAR rom_viktor = 0
VAR rom_sam = 0

// ------------------------------------------------------------------
// Helpers (SPEC §4.3). Skills, factions and characters are passed as strings:
// gain("analytics", 1), rep("team", 3), rel("dana", 1).
// ------------------------------------------------------------------
=== function clamp(value, low, high) ===
~ return MIN(high, MAX(low, value))

=== function gain(skill, n) ===
~ temp amount = n
{ motivation < 30 and n > 0:
    ~ amount = FLOOR(n / 2.0)
- else:
    { motivation > 70 and n > 0:
        ~ amount = n + 1
    }
}
{
    - skill == "analytics":
        ~ analytics = clamp(analytics + amount, 0, 10)
    - skill == "technical":
        ~ technical = clamp(technical + amount, 0, 10)
    - skill == "organisation":
        ~ organisation = clamp(organisation + amount, 0, 10)
    - skill == "leadership":
        ~ leadership = clamp(leadership + amount, 0, 10)
    - skill == "communication":
        ~ communication = clamp(communication + amount, 0, 10)
    - skill == "empathy":
        ~ empathy = clamp(empathy + amount, 0, 10)
    - skill == "business":
        ~ business = clamp(business + amount, 0, 10)
}

=== function spend_energy(n) ===
~ energy = clamp(energy - n, 0, 100)

=== function rest(n) ===
~ energy = clamp(energy + n, 0, 100)

=== function end_episode() ===
{
- energy < 10:
    ~ burnout = clamp(burnout + 10, 0, 100)
- energy < 20:
    ~ burnout = clamp(burnout + 5, 0, 100)
}
~ ally_in_scene = false

=== function rep(faction, n) ===
{
    - faction == "team":
        ~ team = clamp(team + n, 0, 100)
    - faction == "leadership" or faction == "leadership_rep":
        ~ leadership_rep = clamp(leadership_rep + n, 0, 100)
    - faction == "publisher":
        ~ publisher = clamp(publisher + n, 0, 100)
    - faction == "players":
        ~ players = clamp(players + n, 0, 100)
}

=== function rel(character, n) ===
{
    - character == "marta":
        ~ rel_marta = clamp(rel_marta + n, -5, 5)
    - character == "dana":
        ~ rel_dana = clamp(rel_dana + n, -5, 5)
    - character == "helen":
        ~ rel_helen = clamp(rel_helen + n, -5, 5)
    - character == "rina":
        ~ rel_rina = clamp(rel_rina + n, -5, 5)
    - character == "viktor":
        ~ rel_viktor = clamp(rel_viktor + n, -5, 5)
    - character == "ollie":
        ~ rel_ollie = clamp(rel_ollie + n, -5, 5)
    - character == "sam":
        ~ rel_sam = clamp(rel_sam + n, -5, 5)
    - character == "kostya":
        ~ rel_kostya = clamp(rel_kostya + n, -5, 5)
    - character == "ira":
        ~ rel_ira = clamp(rel_ira + n, -5, 5)
    - character == "anton":
        ~ rel_anton = clamp(rel_anton + n, -5, 5)
    - character == "mira":
        ~ rel_mira = clamp(rel_mira + n, -5, 5)
    - character == "teo":
        ~ rel_teo = clamp(rel_teo + n, -5, 5)
    - character == "lev":
        ~ rel_lev = clamp(rel_lev + n, -5, 5)
}

=== function lose(skill, n) ===
{
    - skill == "analytics":
        ~ analytics = clamp(analytics - n, 0, 10)
    - skill == "technical":
        ~ technical = clamp(technical - n, 0, 10)
    - skill == "organisation":
        ~ organisation = clamp(organisation - n, 0, 10)
    - skill == "leadership":
        ~ leadership = clamp(leadership - n, 0, 10)
    - skill == "communication":
        ~ communication = clamp(communication - n, 0, 10)
    - skill == "empathy":
        ~ empathy = clamp(empathy - n, 0, 10)
    - skill == "business":
        ~ business = clamp(business - n, 0, 10)
}

=== function recover(n) ===
~ burnout = clamp(burnout - n, 0, 100)

=== function strain(n) ===
~ burnout = clamp(burnout + n, 0, 100)

=== function motivate(n) ===
~ motivation = clamp(motivation + n, 0, 100)

