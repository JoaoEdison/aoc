#!/usr/local/bin/apl -s

)COPY ../../lib/utils.apl


waypoints ← 'roygbv'
program ← ⍞

last_waypoint ← 'r'
∇Z← Follow instruction;distance
  distance ← (waypoints⍳instruction)-waypoints⍳last_waypoint
  last_waypoint ← instruction
  →(distance>0)⍴RETURN
  distance ← distance+≢waypoints
  RETURN:
    Z ← distance
∇

∇Z← Rearrange ;distance
  arrange ← program
  reference ← 'r'
  sum ← 0
  LOOP:
    far ← 0 reference
    i ← 1
    BEGIN:
      last_waypoint ← reference
      distance ← Follow arrange[i]
      →((1⌷far)≥distance)⍴DONT_PICK
        far ← distance i
      DONT_PICK:
        i ← i + 1
        →(i>≢arrange)⍴END
        →BEGIN
    END:
      sum ← sum + 1⌷far
      idx ← 2⌷far
      reference ← arrange[idx]
      arrange ← arrange Remove idx
      →(≢arrange)⍴LOOP
    Z ← sum
∇


⍝ Part one:
+/Follow¨program
⍝ Part two:
Rearrange

)OFF
