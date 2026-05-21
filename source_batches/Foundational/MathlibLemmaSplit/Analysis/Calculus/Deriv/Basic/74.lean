import Mathlib

lemma deriv_abs'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) (hx : f x ≠ 0) :
    deriv (fun y => ‖f y‖) x = Real.sign (f x) * deriv f x := by
  sorry
