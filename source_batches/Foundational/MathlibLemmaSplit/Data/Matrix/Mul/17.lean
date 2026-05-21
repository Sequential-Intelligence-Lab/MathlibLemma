import Mathlib

lemma dotProduct_nonneg [Fintype m] [LinearOrderedRing α]
    (v w : m → α)
    (hv : ∀ i, 0 ≤ v i) (hw : ∀ i, 0 ≤ w i) :
    0 ≤ v ⬝ᵥ w := by
  sorry
