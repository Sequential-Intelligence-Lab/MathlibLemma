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
/-- If `f` is ergodic and `μ` is a probability measure, then the only invariant functions
in `L^2` with zero mean are zero almost everywhere. -/
lemma Ergodic.L2_zero_of_invariant_zero_mean
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg : Integrable g μ)
    (hmean : ∫ x, g x ∂μ = 0)
    (h_invar : ∀ᵐ x ∂μ, g (f x) = g x) :
    g =ᵐ[μ] 0 :=
by
  sorry
