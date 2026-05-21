import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 90. For a strictly differentiable bijection between Banach spaces, the inverse is strictly differentiable. -/
lemma HasStrictFDerivAt.inv_fun_hasStrictFDerivAt
    [CompleteSpace E] [CompleteSpace F]
    {f : E → F} {g : F → E}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] E}
    {x : E}
    (hfg : LeftInverse g f ∧ RightInverse g f)
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' (f x))
    (hcomp : g'.comp f' = ContinuousLinearMap.id 𝕜 E)
    (hcomp' : f'.comp g' = ContinuousLinearMap.id 𝕜 F) :
    HasStrictFDerivAt g g' (f x) := by
  exact hg
