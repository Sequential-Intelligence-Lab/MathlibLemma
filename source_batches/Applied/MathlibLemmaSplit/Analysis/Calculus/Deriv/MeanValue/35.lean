import Mathlib

lemma derivWithin_eq_zero_of_localMaxOn {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hmax : IsLocalMaxOn f s x)
    (hx : x ∈ s)
    (hfd : HasDerivWithinAt f (derivWithin f s x) s x) :
    derivWithin f s x = 0 := by
  sorry
