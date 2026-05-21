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
/-- A `PreErgodic` map on a finite measure space that preserves measure
implies ergodicity. -/
lemma PreErgodic.ergodic_of_measurePreserving
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hpre : PreErgodic f μ) (hpres : MeasurePreserving f μ μ) :
    Ergodic f μ :=
by
  sorry
