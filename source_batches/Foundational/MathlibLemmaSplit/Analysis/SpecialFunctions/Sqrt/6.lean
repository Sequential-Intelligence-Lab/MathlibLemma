import Mathlib

lemma sqrt_lipschitz_on_with_Icc (a b : ℝ) (h : 0 < a) :
    LipschitzOnWith (Real.sqrtLipConst a b) Real.sqrt (Set.Icc a b) := by
  sorry
