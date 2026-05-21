import Mathlib

lemma derivWithin_eq_zero_of_extreme_on_convex {f : ℝ → ℝ} {D : Set ℝ} {x : ℝ}
    (hD : Convex ℝ D)
    (hx : x ∈ D)
    (hmax : IsLocalMaxOn f D x ∨ IsLocalMinOn f D x)
    (hfd : HasDerivWithinAt f (derivWithin f D x) D x) :
    derivWithin f D x = 0 := by
  sorry
