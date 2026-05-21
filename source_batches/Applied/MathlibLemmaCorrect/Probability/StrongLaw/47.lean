
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_div_of_monotone_sublinear
    (f : ℕ → ℝ) (hmono : Monotone f)
    (hsub : (fun n => f n - n) =o[atTop] fun n : ℕ => (n : ℝ)) :
    Tendsto (fun n : ℕ => f n / n) atTop (𝓝 1) := by
  sorry
