import Mathlib

lemma Module.End.eigenspace_ne_bot_of_hasEigenvalue
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (f : Module.End R M) {μ : R}
    (hμ : Module.End.HasEigenvalue f μ) :
    f.eigenspace μ ≠ ⊥ := by
  sorry