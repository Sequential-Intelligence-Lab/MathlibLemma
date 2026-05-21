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
/-- If `f` is ergodic and preserves a probability measure, then almost every
pair of points is generic for the product system. -/
lemma Ergodic.typical_pair_generic_for_product
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ) :
    (μ.prod μ) {p : α × α |
      Filter.Tendsto (fun n : ℕ =>
        (∑ k in Finset.range (n+1),
          (Measure.dirac (f^[k] p.1)).prod (Measure.dirac (f^[k] p.2))) /
          (n+1)) Filter.atTop
        (Filter.const (μ.prod μ))}ᶜ = 0 :=
by
  sorry
