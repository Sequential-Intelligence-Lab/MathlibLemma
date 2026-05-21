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
/-- If `f` is ergodic and measure-preserving, then every invariant `L^2` function
with finite variance is almost surely constant. -/
lemma Ergodic.ae_const_of_L2_invariant_var
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg : Integrable g μ)
    (h_invar : ∀ᵐ x ∂μ, g (f x) = g x)
    (hvar : ∫ x, (g x - ∫ y, g y ∂μ)^2 ∂μ < ∞) :
    ∃ c : ℝ, g =ᵐ[μ] fun _ => c :=
by
  sorry
