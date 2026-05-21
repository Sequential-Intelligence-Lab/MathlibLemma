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
  have h1 : ∀ (g : M), g • a = a := by
    have h2 : a ∈ MulAction.fixedPoints M α := ha
    simp only [Set.mem_setOf_eq, MulAction.mem_fixedPoints] at h2 ⊢
    all_goals try exact h2
  have h2 : f a ∈ MulAction.fixedPoints M β := by
    have h3 : ∀ (g : M), g • (f a) = f a := by
      intro g
      have h4 : g • (f a) = f a := by
        have h5 : f (g • a) = g • (f a) := by
          apply hf
        have h6 : g • a = a := by
          apply h1
        have h7 : f (g • a) = f a := by
          rw [show g • a = a by exact h6]
        calc
          g • (f a) = f (g • a) := by rw [h5]
          _ = f a := by rw [h7]
      exact h4
    simp only [Set.mem_setOf_eq, MulAction.mem_fixedPoints]
    exact h3
  simp only [Set.mem_setOf_eq]
  exact h2