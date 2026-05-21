import Mathlib

lemma submodule_eq_bot_of_forall
    {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    (S : Submodule R M)
    (h : ∀ x ∈ S, x = (0 : M)) :
    S = ⊥ := by
  sorry