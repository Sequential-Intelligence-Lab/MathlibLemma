import Mathlib

theorem gradient_div
    {f g : F → 𝕜} (hf : DifferentiableAt 𝕜 f x) (hg : DifferentiableAt 𝕜 g x)
    (hx : g x ≠ 0) :
    ∇ (fun y => f y / g y) x =
      (g x)⁻¹ • ∇ f x - f x * (g x)⁻² • ∇ g x := by
  sorry
