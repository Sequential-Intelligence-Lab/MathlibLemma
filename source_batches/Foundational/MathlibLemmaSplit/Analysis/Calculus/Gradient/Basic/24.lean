import Mathlib

theorem gradient_mul
    {f g : F → 𝕜} (hf : DifferentiableAt 𝕜 f x) (hg : DifferentiableAt 𝕜 g x) :
    ∇ (fun y => f y * g y) x = g x • ∇ f x + f x • ∇ g x := by
  sorry
