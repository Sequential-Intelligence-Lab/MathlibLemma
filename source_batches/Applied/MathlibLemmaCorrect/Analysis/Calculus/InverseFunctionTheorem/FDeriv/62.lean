import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 63. Inverse function theorem for functions from `𝕜` to `𝕜`: local monotonicity. -/
lemma HasStrictDerivAt.localStrictMono
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasStrictDerivAt f f' x) (hpos : 0 < f') :
    ∃ s ∈ 𝓝 x, StrictMonoOn f s := by
  sorry
