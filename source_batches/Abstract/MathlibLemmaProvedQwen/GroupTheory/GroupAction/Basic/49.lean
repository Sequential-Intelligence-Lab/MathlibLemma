import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_inter
    [Monoid M] [MulAction M α] (s t : Set α)
    (hs : s ⊆ MulAction.fixedPoints M α)
    (ht : t ⊆ MulAction.fixedPoints M α) :
    s ∩ t ⊆ MulAction.fixedPoints M α := by
  rintro x ⟨hx_s, hx_t⟩
  exact hs hx_s