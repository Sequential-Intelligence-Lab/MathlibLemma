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
/-- If `f` is ergodic and preserves a finite measure `μ`, then the only
`f`-invariant sub-sigma-algebras coincide almost everywhere with the full sigma-algebra. -/
lemma Ergodic.invariant_sigmaSubAlg_trivial
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    (m' : MeasurableSpace α)
    (hsub : m' ≤ ‹MeasurableSpace α›)
    (hinv : ∀ s ∈ m', f ⁻¹' s ∈ m') :
    (∀ s ∈ m', μ s = 0 ∨ μ sᶜ = 0) :=
by
  sorry
