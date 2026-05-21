import Mathlib

theorem HasGradientAtFilter.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {L : Filter E}
    (hg : HasGradientAtFilter g g' x L)
    (hf : HasGradientAtFilter f f' (g x) (map g L)) :
    HasGradientAtFilter (fun y => f (g y)) (⟪f', g'⟫ • g') x L := by
  sorry
