import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv_strictMono_of_pos
    {f : ℝ → ℝ}
    (hdf : ∀ x, DifferentiableAt ℝ f x)
    (hpos : ∀ᶠ x in atTop, 0 < deriv f x) :
    ∀ᶠ x in atTop, StrictMonoOn f (Ioi x) := by
  sorry
