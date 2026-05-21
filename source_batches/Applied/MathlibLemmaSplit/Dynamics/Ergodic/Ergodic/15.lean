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
/-- Pre-ergodicity is preserved under composition of measure-preserving conjugacies. -/
lemma PreErgodic.of_conjugate_trans
    {f : α → α} {f' : β → β} {f'' : γ → γ}
    {μ : Measure α} {ν : Measure β} {ξ : Measure γ}
    {g₁ : α → β} {g₂ : β → γ}
    (hg₁ : MeasurePreserving g₁ μ ν)
    (hg₂ : MeasurePreserving g₂ ν ξ)
    (hf : PreErgodic f μ)
    (hconj₁ : Semiconj g₁ f f')
    (hconj₂ : Semiconj g₂ f' f'') :
    PreErgodic f'' ξ :=
by
  sorry
