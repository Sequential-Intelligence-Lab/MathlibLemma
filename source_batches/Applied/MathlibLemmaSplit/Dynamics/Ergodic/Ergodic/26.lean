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
/-- If `f` is pre-ergodic for `μ` and `μ` is absolutely continuous with respect to `ν`,
then `f` is pre-ergodic for `ν` on any set where the Radon–Nikodym derivative is positive. -/
lemma PreErgodic.of_absolutelyContinuous_on
    {f : α → α} {μ ν : Measure α}
    (hf : PreErgodic f μ)
    (h_ac : μ ≪ ν)
    {s : Set α} (hs : MeasurableSet s)
    (hpos : ∀ᵐ x ∂ν.restrict s, Measure.rnDeriv ν μ x ≠ 0) :
    PreErgodic f (ν.restrict s) :=
by
  sorry
