import Mathlib

/-- Hölder continuity of the map `q ↦ ∫ x>0, x^q e^{-x^p} dx` on compact subsets. -/
lemma Real.holder_integral_rpow_exp_neg_rpow_in_q
    {p : ℝ} (hp : 0 < p) :
    ∀ K : Set ℝ, IsCompact K → ∃ C α > 0,
      ∀ {q₁ q₂ ∈ K},
        |(∫ x in Set.Ioi (0 : ℝ), x ^ q₁ * Real.exp (-(x ^ p))) -
          (∫ x in Set.Ioi (0 : ℝ), x ^ q₂ * Real.exp (-(x ^ p)))|
        ≤ C * |q₁ - q₂| ^ α := by
  sorry
