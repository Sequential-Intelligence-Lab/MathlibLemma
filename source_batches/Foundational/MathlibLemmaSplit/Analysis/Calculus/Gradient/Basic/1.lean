import Mathlib

theorem HasGradientAt.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E}
    (hg : HasGradientAt g g' x)
    (hf : HasGradientAt f f' (g x)) :
    HasGradientAt (fun y => f (g y)) (⟪f', g'⟫ • g') x := by
  sorry
