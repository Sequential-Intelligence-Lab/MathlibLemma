import Mathlib

lemma eLpNorm'_mono_exponent_on {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {f : α → E} {q₁ q₂ : ℝ}
    (hq₁ : 0 ≤ q₁) (hq₂ : q₁ ≤ q₂) (A : Set α) :
    eLpNorm' (fun x => if x ∈ A then f x else 0) q₁ μ
      ≤ eLpNorm' (fun x => if x ∈ A then f x else 0) q₂ μ := by
  sorry
