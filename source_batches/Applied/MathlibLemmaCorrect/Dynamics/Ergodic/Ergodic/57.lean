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
/-- If a transformation is pre-ergodic for a non-σ-finite measure, then it is
pre-ergodic for any σ-finite restriction with the same null sets. -/
lemma PreErgodic.of_sigmaFinite_restrict
    {f : α → α} {μ ν : Measure α} [SigmaFinite ν]
    (hf : PreErgodic f μ)
    (hnull : ∀ s, μ s = 0 ↔ ν s = 0)
    (hdom : ∀ s, μ s = 0 → ν s = 0)
    (heq : ∀ s, μ s < ∞ → ν s = μ s) :
    PreErgodic f ν :=
by
  sorry
