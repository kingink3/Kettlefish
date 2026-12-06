// Engine inputs
VAR player_name = ""
VAR romance_enabled = true
VAR check_result = false
VAR check_chance = 0

// Career and time
VAR role = "Junior Data Analyst"
VAR track = "none"
VAR chapter = 0
VAR episode = 1
VAR day = 1
VAR ally_in_scene = false

VAR analytics = 2
VAR technical = 0
VAR organisation = 0
VAR leadership = 0
VAR communication = 3
VAR empathy = 0
VAR business = 0

VAR team = 50
VAR leadership_rep = 50
VAR publisher = 50
VAR players = 50
VAR energy = 80
VAR burnout = 0
VAR motivation = 55

VAR rel_marta = 0
VAR rel_dana = 0
VAR rel_helen = 0
VAR rel_rina = 0
VAR rel_viktor = 0
VAR rel_ollie = 0
VAR rel_sam = 0
VAR rel_teo = 0
VAR rel_lev = 0
VAR rom_marta = 0
VAR rom_dana = 0
VAR rom_rina = 0
VAR rom_viktor = 0
VAR rom_ollie = 0
VAR rom_sam = 0
VAR rom_teo = 0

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
{ energy < 20:
    ~ burnout = clamp(burnout + 5, 0, 100)
}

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
    - character == "teo":
        ~ rel_teo = clamp(rel_teo + n, -5, 5)
    - character == "lev":
        ~ rel_lev = clamp(rel_lev + n, -5, 5)
}
