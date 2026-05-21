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
/-- If `f` is ergodic and preserves a probability measure, then the set of
points with dense orbit has full measure when the space is separable and metric. -/
lemma Ergodic.ae_dense_orbit
    {α : Type*} [TopologicalSpace α] [MetricSpace α] [SeparableSpace α]
    {μ : Measure α} [IsProbabilityMeasure μ]
    {f : α → α} (hf_cont : Continuous f) (hf : Ergodic f μ) :
    μ {x | SetLike.range (fun n : ℕ => f^[n] x) ⊆ closure (support μ)}ᶜ = 0 :=
by
  sorry
