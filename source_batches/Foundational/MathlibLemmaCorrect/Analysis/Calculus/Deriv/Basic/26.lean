import Mathlib

lemma deriv_inv'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => (f y)⁻¹) x = - deriv f x / (f x)^2 := by
  sorry
