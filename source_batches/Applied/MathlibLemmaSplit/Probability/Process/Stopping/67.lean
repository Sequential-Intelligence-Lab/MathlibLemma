import Mathlib

-- 68. StoppedValue is invariant under modification of u on {τ = ⊤}.
lemma stoppedValue_eq_of_eq_on_ne_top
  {Ω ι β : Type*} [Nonempty ι]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ ω, τ ω ≠ ⊤ → ∀ t, u t ω = v t ω) :
  MeasureTheory.stoppedValue u τ = MeasureTheory.stoppedValue v τ := by
  sorry
