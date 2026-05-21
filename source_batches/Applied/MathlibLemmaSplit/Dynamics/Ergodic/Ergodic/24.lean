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
/-- If `f` is ergodic and `μ` is finite, the only bounded measurable eigenfunctions
of the Koopman operator with eigenvalue of modulus 1 are constants up to a phase. -/
lemma Ergodic.eigenfunction_mod_one_constant
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℂ} (hg : AEStronglyMeasurable g μ)
    (hbounded : ∃ C, ∀ᵐ x ∂μ, ‖g x‖ ≤ C)
    (λ : ℂ) (hλ : Complex.abs λ = 1)
    (heig : ∀ᵐ x ∂μ, g (f x) = λ * g x) :
    ∃ c : ℂ, g =ᵐ[μ] fun _ => c :=
by
  sorry
