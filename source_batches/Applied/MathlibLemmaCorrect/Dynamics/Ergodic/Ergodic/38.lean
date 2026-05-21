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
/-- If `f` is pre-ergodic for two equivalent measures, any set invariant for `f`
has either zero or full measure with respect to both measures. -/
lemma PreErgodic.invariant_set_zero_or_full_for_equiv
    {f : α → α} {μ ν : Measure α}
    (hμ : PreErgodic f μ) (hν : PreErgodic f ν)
    (h_equiv : μ ≪≫ ν)
    {s : Set α} (hs : MeasurableSet s) (h_inv : f ⁻¹' s = s) :
    (μ s = 0 ∨ μ sᶜ = 0) ∧ (ν s = 0 ∨ ν sᶜ = 0) :=
by
  sorry
