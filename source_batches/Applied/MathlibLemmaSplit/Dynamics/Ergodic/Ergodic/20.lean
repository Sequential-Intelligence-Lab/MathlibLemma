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
/-- If `f` is ergodic and `μ` is finite, then any `L^2` function invariant under the Koopman operator
is almost everywhere constant. -/
lemma Ergodic.ae_const_of_L2_invariant
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    [NormedAddCommGroup β] [NormedSpace ℝ β]
    [CompleteSpace β] [SecondCountableTopology β]
    (hf : Ergodic f μ)
    {g : α → β} (hg : AEStronglyMeasurable g μ)
    (hL2 : ∫ x, ‖g (f x) - g x‖^2 ∂μ = 0) :
    ∃ c : β, g =ᵐ[μ] fun _ => c :=
by
  sorry
