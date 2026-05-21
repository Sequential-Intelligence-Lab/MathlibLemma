import Mathlib

lemma spectrum.subset_preimage_aeval_eval₂
    {R S A : Type*} [CommSemiring R] [CommSemiring S]
    [Ring A] [Algebra R S] [Algebra R A] [Algebra S A] [IsScalarTower R S A]
    (a : A) :
    spectrum S a ⊆ {s : S | ∃ r : R, r ∈ spectrum R a ∧ algebraMap R S r = s} := by
  sorry
