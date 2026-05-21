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
/-- If `f` is ergodic and `μ` is finite, then any function `g` such that
`g ∘ f - g` is integrable and has zero integral must be almost everywhere constant. -/
lemma Ergodic.ae_const_of_coboundary_zero
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg_meas : Measurable g)
    (hcob : Integrable (fun x => g (f x) - g x) μ)
    (hmean : ∫ x, (g (f x) - g x) ∂μ = 0) :
    ∃ c : ℝ, g =ᵐ[μ] fun _ => c :=
by
  sorry
