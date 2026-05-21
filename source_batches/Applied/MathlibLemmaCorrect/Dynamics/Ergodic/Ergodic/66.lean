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
/-- If `f` is ergodic for `μ` and `μ` is finite, then any measurable function with bounded
Birkhoff sums must have zero integral. -/
lemma Ergodic.integral_zero_of_bounded_birkhoff_sums
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg_meas : Measurable g)
    (hbounded : ∃ C, ∀ n, ∀ᵐ x ∂μ,
      ∣∑ k in Finset.range (n+1), g (f^[k] x)∣ ≤ C) :
    ∫ x, g x ∂μ = 0 :=
by
  sorry
