#!/usr/bin/env bqn
Partition‿Without‿Union ← •Import "../base_structures/apl.bqn"
While‿IfElse‿If ← •Import "../base_structures/flow.bqn"
IndicesRank2‿ToMatrix ← •Import "../base_structures/2d.bqn"
Has‿IdxOf ← •Import "../base_structures/util.bqn"


# el item
# arr set
Merge ⇐ {
  arr ← 𝕨
  el ← 𝕩

  ⟨⍷∾´el⟩Union arr Without el
}

input ← •FLines"input"

# Transforma os pontos em vetores
input ↩ {•ParseFloat¨',' Partition 𝕩}¨input

# Computa a distância para todos os vizinhos de coord
# siblings arr
# coor v
Distances ← {
  siblings ← 𝕨
  coord ← 𝕩

  {0.5⋆˜+´2⋆˜coord-𝕩}¨siblings
}

# Assume que (≢v)=≢∪v
OrderArests ← {
  mtx ← 𝕩

  v ← ⟨⟩
  i ← 0
  While {𝕤⋄i<≢mtx}‿{𝕤
    v ↩ v∾(i+1)↓i⊑mtx
    i +↩ 1
  }
  ∧v
}

Part1 ← {
  mtx ← 𝕨
  arests ← 𝕩

  i ← 1
  circuits ← ⟨⟩
  While {𝕤⋄i<≢arests}‿{𝕤
    nodes ← ⊑IndicesRank2 ToMatrix mtx=i⊑arests
    nodex ← 0⊑nodes
    nodey ← 1⊑nodes
    has_nodex ← 0
    has_nodey ← 0
    IfElse (1<≢circuits)‿{𝕤
      has_nodex ↩ ∨´{∨´𝕩}¨circuits=nodex
      has_nodey ↩ ∨´{∨´𝕩}¨circuits=nodey
    }‿{𝕤
      IfElse (0=≢circuits)‿{𝕤
        has_nodex ↩ circuits Has nodex
        has_nodey ↩ circuits Has nodey
      }‿{𝕤
        has_nodex ↩ ∨´circuits Has nodex
        has_nodey ↩ ∨´circuits Has nodey
      }
    }
    IfElse (has_nodex∧has_nodey)‿{𝕤
      idx ← circuits ⊑˜ circuits IdxOf nodex
      idy ← circuits ⊑˜ circuits IdxOf nodey
      circuits ↩ circuits Merge idx‿idy
    }‿{𝕤
      IfElse ((¬has_nodex)∧¬has_nodey)‿{𝕤 # Has some of the nodes
        IfElse (0=≢circuits)‿{𝕤
          circuits ↩ ⟨nodes⟩
        }‿{𝕤
          circuits ↩ circuits Union ⟨nodes⟩
        }
      }‿{𝕤
        el ← 0
        idx ← 0
        IfElse (has_nodey)‿{𝕤
          el ↩ nodex
          idx ↩ ⊑circuits IdxOf nodey
        }‿{𝕤
          el ↩ nodey
          idx ↩ ⊑circuits IdxOf nodex
        }
        newv ← ⟨el⟩ Union idx⊑circuits
        circuits ↩ ((idx+1)↓circuits)∾(<newv)∾(idx)↑circuits
      }
    }
    i +↩ 1
  }
  length ← {≢𝕩}¨circuits
  ⊑×´3↑∨length
}

Part2 ← {
  mtx ← 𝕨
  arests ← 𝕩

  last ← 0
  i ← 1
  circuits ← ⟨⟩
  While {𝕤⋄i<≢arests}‿{𝕤
    nodes ← ⊑IndicesRank2 ToMatrix mtx=i⊑arests
    nodex ← 0⊑nodes
    nodey ← 1⊑nodes
    has_nodex ← 0
    has_nodey ← 0
    IfElse (1<≢circuits)‿{𝕤
      has_nodex ↩ ∨´{∨´𝕩}¨circuits=nodex
      has_nodey ↩ ∨´{∨´𝕩}¨circuits=nodey
    }‿{𝕤
      IfElse (0=≢circuits)‿{𝕤
        has_nodex ↩ circuits Has nodex
        has_nodey ↩ circuits Has nodey
      }‿{𝕤
        has_nodex ↩ ∨´circuits Has nodex
        has_nodey ↩ ∨´circuits Has nodey
      }
    }
    IfElse (has_nodex∧has_nodey)‿{𝕤
      idx ← circuits ⊑˜ circuits IdxOf nodex
      idy ← circuits ⊑˜ circuits IdxOf nodey
      circuits ↩ circuits Merge idx‿idy
    }‿{𝕤
      IfElse ((¬has_nodex)∧¬has_nodey)‿{𝕤 # Has some of the nodes
        IfElse (0=≢circuits)‿{𝕤
          circuits ↩ ⟨nodes⟩
        }‿{𝕤
          circuits ↩ circuits Union ⟨nodes⟩
        }
      }‿{𝕤
        el ← 0
        idx ← 0
        IfElse (has_nodey)‿{𝕤
          el ↩ nodex
          idx ↩ ⊑circuits IdxOf nodey
        }‿{𝕤
          el ↩ nodey
          idx ↩ ⊑circuits IdxOf nodex
        }
        newv ← ⟨el⟩ Union idx⊑circuits
        circuits ↩ ((idx+1)↓circuits)∾(<newv)∾(idx)↑circuits
      }
    }
    i +↩ 1
    If ((≢mtx)=≢⊑circuits)‿{𝕤
      last ↩ ×´{⊑𝕩}¨nodes⊏input
      i ↩ ≢arests
    }
  }
  last
}

mtx_dists ← {input Distances 𝕩}¨input
arests ← OrderArests mtx_dists
thousand ← 1000↑arests
•Show mtx_dists Part1 thousand
•Show mtx_dists Part2 arests
