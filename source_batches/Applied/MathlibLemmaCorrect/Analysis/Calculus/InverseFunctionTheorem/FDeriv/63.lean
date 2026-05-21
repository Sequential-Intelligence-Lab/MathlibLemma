import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 64. For strictly differentiable scalar functions with nonzero derivative, mapping of neighborhoods
is a neighborhood. -/
lemma HasStrictDerivAt.map_nhds_eq
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasStrictDerivAt f f' x) (h' : f' ≠ 0) :
    map f (𝓝 x) = 𝓝 (f x) := by
  sorry
