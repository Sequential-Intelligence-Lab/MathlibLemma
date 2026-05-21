import Mathlib

theorem gradient_comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} (x : E)
    (hg : DifferentiableAt 𝕜 g x)
    (hf : DifferentiableAt 𝕜 f (g x)) :
    ∇ (fun y => f (g y)) x = (toDual 𝕜 E).symm ((fderiv 𝕜 f (g x)).comp (fderiv 𝕜 g x)) := by
  sorry
