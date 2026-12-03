"""Rough damage-per-round estimates for the main builds, against 2024 baselines.

Usage: python tools/balance.py   (prints a markdown table)

Assumptions (tune here): primary modifier +3/+4/+5/+5 at levels 1/5/11/17; target AC 13/15/17/19;
target save bonus +2/+3/+5/+7; area spells hit 2 targets. Damage-per-round (DPR) includes misses.
Vampire: per fight = 4 rounds on a full 12 blood; per day = 3 fights of 4 rounds on 18 blood (starts the day
full, plus one feeding). At-will classes have the same DPR per fight and per day.
"""

LEVELS = [1, 5, 11, 17]
MOD = {1: 3, 5: 4, 11: 5, 17: 5}
PB = {1: 2, 5: 3, 11: 4, 17: 6}
AC = {1: 13, 5: 15, 11: 17, 17: 19}
SAVE = {1: 2, 5: 3, 11: 5, 17: 7}


def avg(dice):
    """'2d6' -> 7.0 ; '1d10' -> 5.5"""
    n, d = dice.split("d")
    return int(n or 1) * (int(d) + 1) / 2


def hit(lv, bonus_extra=0, adv=False):
    p = min(0.95, max(0.05, (21 - (AC[lv] - (PB[lv] + MOD[lv] + bonus_extra))) / 20))
    return 1 - (1 - p) ** 2 if adv else p


def save_dmg(lv, dmg, half=True):
    dc = 8 + PB[lv] + MOD[lv]
    fail = min(0.95, max(0.05, (dc - 1 - SAVE[lv]) / 20))
    return dmg * (fail + (1 - fail) * (0.5 if half else 0))


VAMP_RANK = {1: 1, 5: 2, 11: 3, 17: 5}
SPELL_COST = {1: 3, 5: 2, 11: 1, 17: 0}  # Spell Cost column: rank + 3 / +2 / +1 / +0 (1st / 5th / 9th / 17th)
BREATH = ["3d6", "5d6", "7d6", "9d6", "11d6"]  # Breath of the Pyre, ranks I-V
PYRE = [None, "8d6", "10d6", "12d6", "14d6"]  # Pyre, ranks II-V
HELLSPARK = ["1d10", "2d10", "2d10", "3d10", "4d10"]


def spell_cost(lv, rank, discount=0):
    return max(2, rank + SPELL_COST[lv] - discount)


def vampire_best(lv, blood, rounds, discount=0):
    """Best average DPR over `rounds` with `blood` to spend: area spells hit 2 targets, Hellspark otherwise."""
    from itertools import combinations_with_replacement
    top_rank = VAMP_RANK[lv]
    cantrip = avg(HELLSPARK[top_rank - 1]) * hit(lv)
    opts = []
    for rk in range(1, top_rank + 1):
        dice = max(avg(BREATH[rk - 1]), avg(PYRE[rk - 1]) if PYRE[rk - 1] else 0)
        opts.append((spell_cost(lv, rk, discount), save_dmg(lv, dice) * 2))
    best = 0
    for n in range(rounds + 1):
        for combo in combinations_with_replacement(opts, n):
            if sum(c for c, _ in combo) <= blood:
                best = max(best, sum(d for _, d in combo) + (rounds - n) * cantrip)
    return best / rounds


def rows():
    out = []
    for lv in LEVELS:
        r = {"level": lv}
        # --- Werewolf, Wolf Form, always in Frenzy. Attacks: 1, then 2 (+ Feral Flurry from 5th).
        strong = {1: "1d8", 5: "1d10", 11: "1d12", 17: "2d8"}[lv]
        frenzy = {1: "1d4", 5: "1d4", 11: "1d6", 17: "1d8"}[lv]
        weak = {1: "1d6", 5: "1d8", 11: "1d10", 17: "1d12"}[lv]
        per = avg(strong) + MOD[lv] + avg(frenzy)
        attacks = 1 if lv < 5 else 2
        flurry = (avg(weak) + MOD[lv]) * hit(lv) if lv >= 5 else 0  # Feral Flurry: weak weapon, no Frenzy damage
        r["werewolf"] = attacks * per * hit(lv) + flurry
        attacks += 1 if lv >= 5 else 0
        # Stalker node from 3rd: extra dice once per turn (70% of turns have advantage/ally).
        stalk = {1: 0, 5: avg("2d6"), 11: avg("3d6"), 17: avg("4d6")}[lv]
        r["werewolf_stalker"] = r["werewolf"] + stalk * 0.7 * (1 - (1 - hit(lv)) ** attacks)
        # --- Barbarian 2024 (greataxe, rage), no subclass extras.
        rage = {1: 2, 5: 2, 11: 3, 17: 4}[lv]
        b_att = 1 if lv < 5 else 2
        brutal = avg("1d10") if lv >= 9 else 0
        if lv >= 17:
            brutal = avg("2d10")
        r["barbarian"] = b_att * (6.5 + MOD[lv] + rage) * hit(lv) + brutal * hit(lv) * 0.5

        # --- Vampire, Flame specialist. Per fight: 4 rounds on a full 12 blood. Per day: 3 fights of 4 rounds on
        # 18 blood (starts the day full, plus one feeding of ~6). Best mix of casts by brute force; cantrip otherwise.
        r["vampire"] = vampire_best(lv, 12, 4)
        r["vampire_day"] = vampire_best(lv, 18, 12)
        r["vampire_sorc_day"] = vampire_best(lv, 18, 12, discount=1 if lv >= 3 else 0)  # Blood Sorcerer node
        # --- Wizard 2024, same 4-round fight with its slots (best slots), cantrip otherwise.
        w_big = {1: ("3d6", 2), 5: ("8d6", 2), 11: ("10d6", 3), 17: ("14d6", 4)}[lv]
        w_cantrip = {1: "1d10", 5: "2d10", 11: "3d10", 17: "4d10"}[lv]
        w_casts = min(4, w_big[1])
        r["wizard"] = (w_casts * save_dmg(lv, avg(w_big[0])) * 2 + (4 - w_casts) * avg(w_cantrip) * hit(lv)) / 4

        # --- Hunter, crossbow, Aim + Quarry, Watch Shots = 1 + Vigilance.
        shots = {1: 1, 5: 2, 11: 3, 17: 4}[lv]
        quarry = {1: "1d6", 5: "1d8", 11: "1d10", 17: "1d12"}[lv]
        steady = 2 if lv >= 2 else 0
        first = (avg("1d8") + MOD[lv] + avg(quarry)) * hit(lv, steady, adv=True)
        rest = (shots - 1) * (avg("1d8") + MOD[lv]) * hit(lv, steady)
        r["hunter"] = first + rest
        # --- Fighter 2024 (longsword + dueling-ish +2), Extra Attack 1/2/3/3, Action Surge once per 4 rounds.
        f_att = {1: 1, 5: 2, 11: 3, 17: 3}[lv]
        surge = f_att / 4 if lv >= 2 else 0
        r["fighter"] = (f_att + surge) * (4.5 + MOD[lv] + 2) * hit(lv)
        # --- Occultist, Opportunist node + Vital Flaw + Probing Strike, rapier. Attacks: 1, then 2 from 3rd
        # (Opening, a reaction attack without ability modifier). Vital Flaw once per round, on the first hit.
        # Analysis budget for a 4-round fight: Forethought + Probing Strike (+1 in rounds with a hit) must pay for
        # Openings (1 each) and Vital Flaws (1 each). The best split is found by brute force.
        p = hit(lv)
        fore = {1: 2, 5: 3, 11: 4, 17: 4}[lv]
        flaw = avg({1: "1d6", 5: "2d6", 11: "3d6", 17: "4d6"}[lv])
        own = p * (4.5 + MOD[lv]) + 0.05 * 4.5
        opening = p * 4.5 + 0.05 * 4.5
        q2 = 1 - (1 - p) ** 2
        best = 0
        for o in (range(5) if lv >= 3 else [0]):
            for f in range(5):
                if o + f > fore + o * q2 + (4 - o) * p + 1e-9:
                    continue
                f_open = min(f, o)
                dmg = 4 * own + o * opening + f_open * q2 * flaw + (f - f_open) * p * flaw + 0.05 * flaw * f
                best = max(best, dmg / 4)
        r["occultist"] = best
        # --- Rogue 2024, rapier, Sneak Attack every turn, one attack.
        sa = avg(f"{(lv + 1) // 2}d6")
        r["rogue"] = p * (4.5 + MOD[lv] + sa) + 0.05 * (4.5 + sa)

        # --- Support value: damage added to 3 allies plus damage prevented from one enemy, per round.
        ally_hit = 4.5 + MOD[lv] + 2
        f_att = {1: 1, 5: 2, 11: 3, 17: 3}[lv]
        n_e, e_dmg = {1: (2, 5), 5: (3, 12), 11: (3, 23), 17: (4, 26)}[lv]
        e_hit = 0.65
        dc = 8 + PB[lv] + MOD[lv]
        fail = min(0.95, max(0.05, (dc - 1 - SAVE[lv]) / 20))
        adv_gain = (1 - (1 - p) ** 2) - p
        sub_die = {1: 2.5, 5: 2.5, 11: 3.5, 17: 4.5}[lv]
        # Occultist support build, 4-round fight: Seed of Doubt each round (action, 1), Subvert each round (+1),
        # The Tell (1) with what is left: Forethought + 4 Subverts - 4 Seeds. The first round's Bonus Action
        # goes to Scrutinize (Exploit doesn't mark), so at most 3 Tells.
        tells = min(3, fore)
        seed = fail * n_e * e_dmg * (e_hit - e_hit ** 2)
        tell = tells / 4 * 3 * adv_gain * ally_hit
        subvert = e_dmg * min(e_hit, sub_die / 20)
        r["occultist_support"] = seed + tell + subvert
        # Bard 2024: Bless on 3 allies (+2.5 to hit), Vicious Mockery each round.
        bless = 3 * f_att * (2.5 / 20) * ally_hit
        mock = fail * (avg({1: "1d6", 5: "2d6", 11: "3d6", 17: "4d6"}[lv]) + e_dmg * (e_hit - e_hit ** 2))
        r["bard_support"] = bless + mock
        # Occultist, Physician node (3rd): Not Yet (Exploit effect, 2 AP) heals 2d8 + the level. Its one Reaction per
        # round either heals (2 AP) or Subverts (+1 AP). AP starts at Forethought + 1 (Initiative Subvert). The action
        # stays free: a weapon attack (no AP). Healing counts 1:1 with damage prevented (generous: ignores overheal).
        if lv >= 3:
            ap, heals, subs = fore + 1, 0, 0
            for _ in range(4):
                if ap >= 2:
                    ap, heals = ap - 2, heals + 1
                else:
                    ap, subs = min(5, ap + 1), subs + 1
            r["occultist_healer"] = (heals * (avg("2d8") + lv) + subs * subvert) / 4 + own
            r["healer_heals"] = heals
        else:
            r["occultist_healer"], r["healer_heals"] = None, 0
        out.append(r)
    return out


def main():
    print("| Level | Werewolf | Werewolf (Stalker) | Barbarian | Vampire per fight | Vampire per day | "
          "Vampire (Blood Sorcerer) per day | Wizard | Hunter | Fighter |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    for r in rows():
        print(f"| {r['level']} | {r['werewolf']:.1f} | {r['werewolf_stalker']:.1f} | {r['barbarian']:.1f} | "
              f"{r['vampire']:.1f} | {r['vampire_day']:.1f} | {r['vampire_sorc_day']:.1f} | "
              f"{r['wizard']:.1f} | {r['hunter']:.1f} | {r['fighter']:.1f} |")
    print()
    print("| Level | Occultist (Opportunist) | Rogue | Occultist support value | Occultist (Physician) value | Bard support value |")
    print("|---|---|---|---|---|---|")
    for r in rows():
        heal = "n/a" if r["occultist_healer"] is None else f"{r['occultist_healer']:.1f} ({r['healer_heals']} heals)"
        print(f"| {r['level']} | {r['occultist']:.1f} | {r['rogue']:.1f} | {r['occultist_support']:.1f} | {heal} | {r['bard_support']:.1f} |")


if __name__ == "__main__":
    main()
