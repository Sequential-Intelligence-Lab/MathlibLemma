import Mathlib

lemma dotProduct_eq_zero_iff_of_nonneg [Fintype m] [LinearOrderedRing α]
    (v w : m → α)
    (hv : ∀ i, 0 ≤ v i) (hw : ∀ i, 0 ≤ w i) :
    v ⬝ᵥ w = 0 ↔ ∀ i, v i = 0 ∨ w i = 0 := by
  sorry
