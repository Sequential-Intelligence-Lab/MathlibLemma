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
/-- Pre-ergodicity is preserved under finite products of identical systems. -/
lemma PreErgodic.finite_prod
    {f : α → α} {μ : Measure α} (hf : PreErgodic f μ) (n : ℕ) :
    PreErgodic (fun x : (Fin n → α) => fun i => f (x i))
      (Measure.pi (fun _ : Fin n => μ)) :=
by
  sorry
