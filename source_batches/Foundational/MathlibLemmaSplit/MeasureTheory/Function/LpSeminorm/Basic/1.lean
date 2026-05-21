import Mathlib

lemma eLpNorm'_strict_mono_exponent {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} {q₁ q₂ : ℝ}
    (hq₁ : 0 < q₁) (hq₂ : q₁ < q₂) :
    eLpNorm' f q₁ μ < eLpNorm' f q₂ μ ∨ eLpNorm' f q₂ μ = ∞ := by
  sorry
