import Mathlib

lemma Module_End_isEigenvalue_iff_isEigenvector
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
    (f : Module.End R M) (μ : R) :
    Module.End.HasEigenvalue f μ ↔
      ∃ v ≠ (0 : M), f v = μ • v := by
  sorry