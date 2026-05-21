import Mathlib

-- 42. Bounded convergence for stopped values (integral).
lemma stoppedValue_integral_tendsto
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (u : ι → Ω → E)
  (τ_n : ℕ → Ω → WithTop ι)
  (τ : Ω → WithTop ι)
  (hτn : ∀ n, ∀ᵐ ω ∂μ, τ_n n ω ≠ ⊤)
  (hτ : ∀ᵐ ω ∂μ, τ ω ≠ ⊤)
  (hlim : ∀ᵐ ω ∂μ, Filter.Tendsto (fun n => (τ_n n ω)) Filter.atTop (nhds (τ ω)))
  (hbd : ∃ C, ∀ n, ∀ᵐ ω ∂μ, ‖MeasureTheory.stoppedValue u (τ_n n) ω‖ ≤ C)
  (hint : ∀ n, Integrable (MeasureTheory.stoppedValue u (τ_n n)) μ)
  (hintτ : Integrable (MeasureTheory.stoppedValue u τ) μ) :
  Filter.Tendsto (fun n =>
    ∫ ω, MeasureTheory.stoppedValue u (τ_n n) ω ∂μ)
    Filter.atTop
    (nhds (∫ ω, MeasureTheory.stoppedValue u τ ω ∂μ)) := by
  sorry
