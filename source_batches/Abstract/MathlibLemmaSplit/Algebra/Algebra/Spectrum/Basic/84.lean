import Mathlib

lemma spectrum.inter_preimage_algHom_subset
    {R A B : Type*} [CommSemiring R] [Ring A] [Ring B]
    [Algebra R A] [Algebra R B]
    (f : A →ₐ[R] B) (a : A) :
    spectrum R a ∩ (fun r : R => r) ⁻¹' spectrum R (f a)
      = spectrum R (f a) := by
  sorry
