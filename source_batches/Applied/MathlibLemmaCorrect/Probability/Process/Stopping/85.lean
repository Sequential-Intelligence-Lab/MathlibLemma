import Mathlib

-- 86. If τ is integrable as a random variable, then its σ-algebra is contained in the σ-algebra of integrable sets.
lemma IsStoppingTime.sigmaFinite_of_integrable
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι] [SigmaFinite μ]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hint : ∫ ω, (‖(τ ω).untopD (Classical.arbitrary ι)‖ : ℝ) ∂μ < ∞) :
  SigmaFinite (μ.trim hτ.measurableSpace_le) := by
  sorry
