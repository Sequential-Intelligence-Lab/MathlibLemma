import Mathlib

lemma linearMap_ker_sub_eq_eigenspace_fixed
    (R M : Type*) [Field R] [AddCommGroup M] [Module R M]
    (f : Module.End R M) (μ : R) :
    LinearMap.ker (f - μ • LinearMap.id) = f.eigenspace μ := by
  sorry