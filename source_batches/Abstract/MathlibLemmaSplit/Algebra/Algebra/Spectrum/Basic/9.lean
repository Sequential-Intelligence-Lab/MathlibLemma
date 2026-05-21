import Mathlib

lemma spectrum.smul_subset_smul_of_isClosed
    {R A : Type*} [Field R] [Ring A] [Algebra R A] [TopologicalSpace R]
    (a : A) (c : R) :
    c • spectrum R a ⊆ spectrum R (c • a) := by
  sorry
