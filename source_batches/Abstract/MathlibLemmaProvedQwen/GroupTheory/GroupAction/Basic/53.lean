import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.preimage_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ (g : M) (a : α), f (g • a) = g • f a) :
    MulAction.fixedPoints M α ⊆
      {a : α | f a ∈ MulAction.fixedPoints M β} := by
  intro a ha
  intro g
  rw [← hf g a]
  rw [ha g]