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
/-- If `f` is pre-ergodic and `s` is an invariant measurable set of positive and finite measure,
then the restriction of `μ` to `s` is also pre-ergodic for `f`. -/
lemma PreErgodic.restrict_of_invariant
    {f : α → α} {μ : Measure α} (hf : PreErgodic f μ)
    {s : Set α} (hs : MeasurableSet s)
    (h_inv : f ⁻¹' s = s) (hpos : μ s ≠ 0) (hfin : μ s ≠ ∞) :
    PreErgodic f (μ.restrict s) :=
by
  sorry
