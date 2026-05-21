import Mathlib

lemma spectrum.subset_of_isEigenvalue_family
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    {a : A} (V : Set A)
    (hV : ∀ v ∈ V, v ≠ 0 → ∃ r : R, a * v = algebraMap R A r * v) :
    (⋃ v ∈ V, {r : R | ∃ h : v ≠ 0, a * v = algebraMap R A r * v}) ⊆ spectrum R a := by
  sorry
