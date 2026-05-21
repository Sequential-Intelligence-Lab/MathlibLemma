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
/-- If `f` is pre-ergodic and `μ` is sigma-finite, then the invariant sets modulo null sets
form a trivial σ-algebra. -/
lemma PreErgodic.invariant_sigma_algebra_mod_null_trivial
    {f : α → α} {μ : Measure α} [SigmaFinite μ]
    (hf : PreErgodic f μ) :
    ∀ s, MeasurableSet s → (f ⁻¹' s =ᵐ[μ] s) → μ s = 0 ∨ μ sᶜ = 0 :=
by
  sorry
