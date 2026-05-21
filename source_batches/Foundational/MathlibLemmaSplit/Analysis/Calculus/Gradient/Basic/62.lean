import Mathlib

theorem HasGradientAtFilter.comp_tendsto
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {L' : Filter E}
    (hg : HasGradientAtFilter g g' x L')
    (hf : HasGradientAt f f' (g x)) :
    HasGradientAtFilter (fun y => f (g y)) (⟪f', g'⟫ • g') x L' := by
  sorry
