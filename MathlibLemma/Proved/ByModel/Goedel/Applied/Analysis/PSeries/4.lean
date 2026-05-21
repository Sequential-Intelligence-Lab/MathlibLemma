import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma SuccDiffBounded_mono_of_strictMono {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hu : StrictMono u) :
    Monotone u := by
  have h_main : Monotone u := by
    intro n m hnm
    -- We consider two cases: n = m and n < m.
    cases' lt_or_eq_of_le hnm with hnm' hnm'
    · -- Case: n < m
      -- Since u is strictly monotone, u n < u m, hence u n ≤ u m.
      have h₁ : u n < u m := hu hnm'
      exact le_of_lt h₁
    · -- Case: n = m
      -- Then u n = u m, hence u n ≤ u m.
      rw [hnm']
      <;> simp
  exact h_main