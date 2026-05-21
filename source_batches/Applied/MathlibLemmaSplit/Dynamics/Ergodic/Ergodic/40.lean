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
/-- If `f` is quasi-ergodic and `μ` is sigma-finite, then any sequence of
almost invariant measurable sets stabilizes in measure. -/
lemma QuasiErgodic.seq_ae_invariant_stabilize
    {f : α → α} {μ : Measure α} [SigmaFinite μ]
    (hq : QuasiErgodic f μ)
    (S : ℕ → Set α) (hS : ∀ n, MeasurableSet (S n))
    (h_ae : ∀ n, f ⁻¹' S n =ᵐ[μ] S n) :
    ∃ N, ∀ n ≥ N, μ (S n.symmDiff S N) = 0 :=
by
  sorry
