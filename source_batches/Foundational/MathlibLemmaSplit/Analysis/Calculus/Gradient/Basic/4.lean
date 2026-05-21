import Mathlib

theorem gradientWithin_comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {s' : Set E} (x : E)
    (hg : DifferentiableWithinAt 𝕜 g s' x)
    (hf : DifferentiableWithinAt 𝕜 f (g '' s') (g x)) :
    gradientWithin (fun y => f (g y)) s' x =
      (toDual 𝕜 E).symm ((fderivWithin 𝕜 f (g '' s') (g x)).comp (fderivWithin 𝕜 g s' x)) := by
  sorry
