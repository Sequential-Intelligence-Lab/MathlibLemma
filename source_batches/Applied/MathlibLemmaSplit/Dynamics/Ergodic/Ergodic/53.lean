import Mathlib


variable {α β γ δ G H : Type*}
variable {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
variable {mδ : MeasurableSpace δ} {μ μ₁ μ₂ ν : Measure α} {νβ : Measure β}
variable {f g h : α → α} {T S : Set α}
variable {φ : α → β} {ψ : β → α}
variable {fβ : β → β} {fγ : γ → γ}
variable {eα : α ≃ᵐ α} {eβ : β ≃ᵐ β}

/-!
  Additional speculative lemmas about `PreErgodic`, `Ergodic`, `QuasiErgodic`
  and their interaction with other measure-theoretic structures.
-/

open MeasureTheory
/-- If `f` is ergodic and measure-preserving, then the empirical measures along
typical orbits converge weakly to `μ`. -/
lemma Ergodic.empirical_measures_weak_convergence
    {α : Type*} [TopologicalSpace α] [PolishSpace α]
    {μ : Measure α} [IsProbabilityMeasure μ]
    {f : α → α} (hf_meas : Measurable f)
    (hf : Ergodic f μ) :
    ∀ᵐ x ∂μ,
      Filter.Tendsto
        (fun n : ℕ => (1 : ℝ≥0∞) / (n+1) •
          (∑ k in Finset.range (n+1), Measure.dirac (f^[k] x)))
        Filter.atTop
        (Filter.const μ) :=
by
  sorry
