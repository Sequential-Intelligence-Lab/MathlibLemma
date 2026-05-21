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
/-- The pushforward of an ergodic measure under a factor map is ergodic. -/
lemma Ergodic.pushforward_factor
    {f : α → α} {μ : Measure α}
    {β : Type*} [mβ : MeasurableSpace β] {φ : α → β}
    (hf : Ergodic f μ)
    (hφ : Measurable φ)
    (hfactor : ∀ x, φ (f x) = φ x)
    (h_surj : ∀ᵐ y ∂Measure.map φ μ, ∃ x, φ x = y) :
    Ergodic (fun y : β => y) (Measure.map φ μ) :=
by
  sorry
