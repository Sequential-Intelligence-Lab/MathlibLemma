import Mathlib

theorem HasFDerivAtFilter.comp_const_left_filter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G} {L : Filter G}
    {f' : G →L[𝕜] E} :
    HasFDerivAtFilter f f' x L →
    HasFDerivAtFilter (fun y : G => (fun _ : F => c) (c)) (0 : G →L[𝕜] F) x L := by
  intro _hf
  -- Simplify the function: it's just the constant function `fun _ : G => c`
  have hfun : (fun y : G => (fun _ : F => c) (c)) = fun _ : G => c := by
    funext y
    rfl
  -- Use the standard lemma: derivative of a constant function is zero
  have hconst :
      HasFDerivAtFilter (fun _ : G => c) (0 : G →L[𝕜] F) x L := by
    simpa using (hasFDerivAtFilter_const (c := c) (x := x) (L := L))
  -- Transport along the function equality
  simpa [hfun] using hconst
