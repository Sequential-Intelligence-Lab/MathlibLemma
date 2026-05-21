
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_indicator_eq_truncation {α} (s : Set α) (f : α → ℝ) (A : ℝ) :
    truncation (s.indicator f) A =
      fun x => if x ∈ s then truncation f A x else 0 := by
  sorry
