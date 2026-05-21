
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_comp {α β} (f : α → β) (g : β → ℝ) (A : ℝ) :
    truncation (g ∘ f) A = truncation g A ∘ f := by
  ext x
  simp [truncation, Function.comp]
