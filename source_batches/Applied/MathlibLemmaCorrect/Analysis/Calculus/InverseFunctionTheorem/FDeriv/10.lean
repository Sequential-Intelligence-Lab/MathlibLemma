import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 11. Strict differentiability of `fst` from a product space. -/
lemma hasStrictFDerivAt_fst
    {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    (x : E × E') :
    HasStrictFDerivAt Prod.fst
      (ContinuousLinearMap.fst 𝕜 E E') x := by
  sorry
