import Mathlib

lemma HasDerivAt.comp_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : F → 𝕜} {g : 𝕜 → F} {x : 𝕜} {f' : F →L[𝕜] 𝕜} {g' : F}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f (g y)) (f' g') x := by
  -- Turn `hg` into a Fréchet derivative
  have hgF : HasFDerivAt g ((1 : 𝕜 →L[𝕜] 𝕜).smulRight g') x :=
    hg.hasFDerivAt
  -- Apply the chain rule for Fréchet derivatives
  have hcomp :
      HasFDerivAt (fun y => f (g y))
        (f'.comp ((1 : 𝕜 →L[𝕜] 𝕜).smulRight g')) x :=
    hf.comp x hgF
  -- Identify the composed Fréchet derivative with the standard scalar derivative map
  have hEq :
      f'.comp ((1 : 𝕜 →L[𝕜] 𝕜).smulRight g') =
        (1 : 𝕜 →L[𝕜] 𝕜).smulRight (f' g') := by
    ext t
    simp [ContinuousLinearMap.comp_apply, ContinuousLinearMap.smulRight_apply]
  -- Rewrite the derivative using this identification
  have hF :
      HasFDerivAt (fun y => f (g y))
        ((1 : 𝕜 →L[𝕜] 𝕜).smulRight (f' g')) x := by
    simpa [hEq] using hcomp
  -- Conclude as a scalar derivative using the definition of `HasDerivAt`
  simpa [HasDerivAt] using hF