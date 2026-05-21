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
/-- Ergodicity is preserved under taking measurable factors with injective factor map. -/
lemma Ergodic.of_injective_factor
    {f : α → α} {μ : Measure α}
    {β : Type*} [mβ : MeasurableSpace β]
    {φ : α → β} (hφ : Measurable φ) (hinj : Injective φ)
    (hf : Ergodic f μ)
    (hfactor : ∀ x, φ (f x) = φ x) :
    Ergodic (fun y : β => y) (Measure.map φ μ) :=
by
  sorry
