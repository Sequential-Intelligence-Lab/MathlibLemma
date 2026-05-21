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
/-- If `f` is ergodic and `g` is a measure-preserving map commuting with `f`,
then `g` is almost everywhere equal to the identity on a probability space. -/
lemma Ergodic.ae_eq_id_of_commute
    {f g : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ) (hg : MeasurePreserving g μ μ)
    (hcomm : g ∘ f = f ∘ g) :
    g =ᵐ[μ] id :=
by
  sorry
