import Mathlib

theorem gradient_sub (hf : DifferentiableAt 𝕜 f x) {g : F → 𝕜}
    (hg : DifferentiableAt 𝕜 g x) :
    ∇ (fun y => f y - g y) x = ∇ f x - ∇ g x := by
  sorry
