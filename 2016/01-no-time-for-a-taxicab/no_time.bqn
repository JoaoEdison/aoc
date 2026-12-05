#!/usr/bin/env bqn
Partition‿PartitionEnclose‿Intersection‿Union ← •Import "../base_structures/apl.bqn"
IfElse‿If‿Switch ← •Import "../base_structures/flow.bqn"


input ← ⊑•FLines"input"
input ↩ ',' Partition input

direction ← 0
position ← 0‿0
history ← ⟨⟩
first ← ⟨⟩
CountOffset ← {
  step ← 𝕩

  count ← •ParseFloat⊑(step∊"0123456789") PartitionEnclose step
  IfElse (('R'=1⊑step)∨'R'=0⊑step)‿{𝕤
    direction ↩ 4|direction+1
  }‿{𝕤
    direction ↩ direction-1
    If (direction<0)‿{𝕤
      direction ↩ 3
    }
  }
  new ← ⟨⟩
  Switch ⟨direction
    0 ⋄ {𝕤⋄
      new ↩ {position-𝕩}¨0∾⌜↕count
      position ↩ position - 0‿1×count
    }
    1 ⋄ {𝕤⋄
      new ↩ {position+𝕩}¨(↕count)∾⌜0
      position ↩ position + 1‿0×count
    }
    2 ⋄ {𝕤⋄
      new ↩ {position+𝕩}¨0∾⌜↕count
      position ↩ position + 0‿1×count
    }
    3 ⋄ {𝕤⋄
      new ↩ {position-𝕩}¨(↕count)∾⌜0
      position ↩ position - 1‿0×count
    }
  ⟩
  found ← new Intersection history
  If ((¬≢first)∧0<≢found)‿{𝕤
    first ↩ found
  }
  history ↩ history Union new
}

CountOffset¨input
•Show +´|position
•Show +´|⊑first
