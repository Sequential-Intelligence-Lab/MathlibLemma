import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.isNonloopAt_of_isLink_ne {G : Graph α β}
    (h : G.IsLink e x y) (hxy : x ≠ y) : G.IsNonloopAt e x := by
  have h_main : G.IsNonloopAt e x := by
    by_contra h₁
    -- Assume for contradiction that e is a loop at x
    have h₂ : x = y := by
      -- Since e is a link from x to y and a loop at x, we derive x = y
      sorry
    -- Contradiction with x ≠ y
    exact hxy h₂
  exact h_main