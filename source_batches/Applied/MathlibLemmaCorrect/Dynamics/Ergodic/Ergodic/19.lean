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
/-- Ergodicity is preserved under measurable isomorphisms of probability spaces. -/
lemma Ergodic.comp_measurableEquiv_prob
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    {β : Type*} {mβ : MeasurableSpace β} {ν : Measure β}
    [IsProbabilityMeasure ν] (e : α ≃ᵐ β)
    (he : MeasurePreserving e μ ν)
    (hf : Ergodic f μ) :
    Ergodic (e ∘ f ∘ e.symm) ν :=
by
  sorry
