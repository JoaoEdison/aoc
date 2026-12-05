#!/usr/bin/env bqn


input ← •FLines"input"

ids ← •BQN¨input
uniq ← ⍷ids
most_common ← {+´ids=𝕩}¨uniq
•Show ×´3↑(⍒most_common) ⊏ uniq
•Show ×´3↑(⍋most_common) ⊏ uniq
