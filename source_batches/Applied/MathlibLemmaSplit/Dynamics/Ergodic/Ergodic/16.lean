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
/-- If `f` is ergodic and `g` is a measurable involution commuting with `f`,
then `g` is either almost everywhere the identity or almost everywhere sends each point
into a single two-cycle. -/
lemma Ergodic.involution_commuting_structure
    {f g : α → α} {μ : Measure α}
    (hf : Ergodic f μ) [IsProbabilityMeasure μ]
    (hg : Measurable g) (hinv : ∀ x, g (g x) = x)
    (hcomm : g ∘ f = f ∘ g) :
    (g =ᵐ[μ] id) ∨
      ∃ t : Set α, MeasurableSet t ∧
        (∀ᵐ x ∂μ, x ∈ t ∧ g x ∉ t) ∧
        (∀ᵐ x ∂μ, g x ∈ t ↔ x ∉ t) :=
by
  sorry
