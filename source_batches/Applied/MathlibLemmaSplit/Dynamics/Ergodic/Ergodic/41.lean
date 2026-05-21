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
/-- If `f` is ergodic and `μ` is finite, any bounded measurable function
whose time averages are uniformly bounded must be integrable. -/
lemma Ergodic.integrable_of_bounded_time_averages
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg_meas : Measurable g)
    (hbounded : ∃ C, ∀ n, ∥(∫ x, (∑ k in Finset.range (n+1), g (f^[k] x)) ∂μ) / (n+1)∥ ≤ C) :
    Integrable g μ :=
by
  sorry
