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
/-- Ergodicity is preserved upon adding a null-invariant component to the measure. -/
lemma Ergodic.add_null_invariant
    {f : α → α} {μ ν : Measure α}
    (hf : Ergodic f μ)
    (hnull : ν ≪ μ)
    (hpres : MeasurePreserving f (μ + ν) (μ + ν)) :
    Ergodic f (μ + ν) :=
by
  sorry
