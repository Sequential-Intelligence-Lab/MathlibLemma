import Mathlib

lemma derivWithin_eq_zero_of_localMinOn {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hmin : IsLocalMinOn f s x)
    (hx : x ∈ s)
    (hfd : HasDerivWithinAt f (derivWithin f s x) s x) :
    derivWithin f s x = 0 := by
  sorry
