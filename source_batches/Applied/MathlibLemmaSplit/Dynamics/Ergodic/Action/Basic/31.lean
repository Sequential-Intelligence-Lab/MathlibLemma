import Mathlib

/-- If an ergodic action preserves a finite measure, then almost every point has
dense orbit in the support of `μ`. -/
lemma ergodicSMul_dense_orbit_ae
    {G α : Type*} [Group G] [MulAction G α]
    [TopologicalSpace α] [MeasurableSpace α]
    (μ : Measure α) [FiniteMeasure μ] [ErgodicSMul G α μ]
    (h_meas : ∀ g : G, Measurable (fun x : α => g • x)) :
    ∀ᵐ x ∂μ, Closure (MulAction.orbit G x) = support μ := by
  sorry
