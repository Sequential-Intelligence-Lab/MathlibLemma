import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 12. Strict differentiability of `snd` from a product space. -/
lemma hasStrictFDerivAt_snd
    {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    (x : E × E') :
    HasStrictFDerivAt Prod.snd
      (ContinuousLinearMap.snd 𝕜 E E') x := by
  sorry
