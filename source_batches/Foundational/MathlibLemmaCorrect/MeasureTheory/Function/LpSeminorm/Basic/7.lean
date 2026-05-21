import Mathlib

lemma eLpNorm'_eq_of_eq_on {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f g : α → E} {q : ℝ} {s : Set α}
    (hset : μ sᶜ = 0) (hfg : ∀ x ∈ s, f x = g x) :
    eLpNorm' f q μ = eLpNorm' g q μ := by
  sorry
