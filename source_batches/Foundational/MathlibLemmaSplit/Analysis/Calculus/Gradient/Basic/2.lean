import Mathlib

theorem HasGradientWithinAt.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {s' : Set E}
    (hg : HasGradientWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' (g '' s') (g x)) :
    HasGradientWithinAt (fun y => f (g y)) (⟪f', g'⟫ • g') s' x := by
  sorry
