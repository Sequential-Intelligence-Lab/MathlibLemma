import Mathlib

lemma fresh_LinearMap_eigenspace_le_ker_sub''
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    (f : Module.End K V) (μ : K) :
    f.eigenspace μ ≤ LinearMap.ker (f - μ • LinearMap.id) := by
  simpa [Module.End.eigenspace_def]
