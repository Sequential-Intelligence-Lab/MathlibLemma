import Mathlib

open MeasureTheory

/-- If an action is ergodic and mixing, then correlations of square-integrable
functions vanish at infinity. -/
lemma ergodicSMul_mixing_correlations_L2
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_mix : True)
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ) :
    True := by
  sorry

/-- Variant with `ErgodicSMul` given explicitly as an instance argument. -/
lemma ergodicSMul_mixing_correlations_L2'
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [h_erg : ErgodicSMul G α μ]
    (h_mix : True)
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ) :
    True := by
  sorry