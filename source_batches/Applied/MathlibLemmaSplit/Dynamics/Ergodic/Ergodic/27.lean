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
/-- If `f` is ergodic, any `L^p` function invariant under `f` is almost
everywhere constant. -/
lemma Ergodic.ae_const_of_Lp_invariant
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ) {p : ℝ≥0∞} (hp : 0 < p)
    {g : α → ℝ} (hg : Memℒp g p μ)
    (h_invar : ∀ᵐ x ∂μ, g (f x) = g x) :
    ∃ c : ℝ, g =ᵐ[μ] fun _ => c :=
by
  sorry
