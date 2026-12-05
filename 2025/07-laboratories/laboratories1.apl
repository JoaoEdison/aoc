#!/usr/local/bin/apl -s

)COPY ../base_structures/2d.apl


input ← ⎕FIO[49] 'input'
grid ← ⊃input

∇count← splitters Simulate beams
  count ← 0
  BEGIN:
    →(0=≢beams)⍴0
    ⍝ Move beams
    beams ← {(1 0)+⍵}¨beams
    splitted ← splitters∩beams
    count ← count + ≢splitted
    beams ← beams ~ splitted
    ⍝ Divide splitted beams
    splitted ← ({⍵+(0 1)}¨splitted),{⍵-(0 1)}¨splitted
    beams ← ∪beams ∪ splitted
    ⍝ If touched margin, then vanishes
    beams ← grid RemoveInMargin beams
    →BEGIN
∇

start ← ⍸⊃'S'=input
splitters ← ⍸⊃'^'=input

splitters Simulate start

)OFF
