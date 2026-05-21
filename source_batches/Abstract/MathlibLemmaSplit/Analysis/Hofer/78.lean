import Mathlib

/-- If `f : ℝ → ℝ` is differentiable everywhere and `deriv f` is integrable on every bounded
interval, then `f` is absolutely continuous on compact intervals. -/
lemma absolutelyContinuous_on_Icc_of_deriv_integrable
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (hint : ∀ a b, a ≤ b → IntervalIntegrable (deriv f) volume a b) :
    ∀ a b, a ≤ b → MeasureTheory.AEStronglyMeasurable
      (fun x => deriv f x) volume
      ∧ (∀ ε > 0, ∃ δ > 0, ∀ {n} (p : Fin n → ℝ × ℝ),
            (∀ i, (p i).1 < (p i).2) →
            (∀ i, (p i).1 ≥ a ∧ (p i).2 ≤ b) →
            (∑ i, ((p i).2 - (p i).1)) < δ →
            (∑ i, |f (p i).2 - f (p i).1|) < ε) := by
  sorry
