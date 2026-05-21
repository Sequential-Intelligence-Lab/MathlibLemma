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
/-- If `f` is pre-ergodic and `μ` is sigma-finite, then any sequence of
measurable sets decreasing to an invariant set has measure converging to either 0 or full. -/
lemma PreErgodic.decreasing_to_invariant_limit_measure
    {f : α → α} {μ : Measure α} [SigmaFinite μ]
    (hf : PreErgodic f μ)
    (S : ℕ → Set α) (hS : ∀ n, MeasurableSet (S n))
    (hmono : ∀ n, S (n+1) ⊆ S n)
    (h_invar : f ⁻¹' (⋂ n, S n) = ⋂ n, S n) :
    (μ (⋂ n, S n) = 0 ∧ (∀ n, μ (S n) →ᵐ[μ] 0)) ∨
      (μ (⋂ n, S n)ᶜ = 0 ∧ (∀ n, μ (S nᶜ) →ᵐ[μ] 0)) :=
by
  sorry
