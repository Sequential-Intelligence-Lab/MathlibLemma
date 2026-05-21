
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_eq_self_ae_of_bound {α} {m : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) (A : ℝ) (hA : 0 < A) :
    (∀ᵐ x ∂μ, |f x| ≤ A) →
    (truncation f A =ᵐ[μ] f) := by
  sorry
