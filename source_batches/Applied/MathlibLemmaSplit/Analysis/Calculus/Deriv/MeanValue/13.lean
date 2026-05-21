import Mathlib

lemma derivWithin_eq_zero_of_localExtrema_Icc {f : ℝ → ℝ} {a b x : ℝ}
    (hx : x ∈ Set.Icc a b)
    (hxf : IsLocalMaxOn f (Set.Icc a b) x)
    (hfd : HasDerivWithinAt f (derivWithin f (Set.Icc a b) x) (Set.Icc a b) x) :
    derivWithin f (Set.Icc a b) x = 0 := by
  sorry
