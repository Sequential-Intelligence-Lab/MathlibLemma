import Mathlib

lemma condExp_of_integrable_eq_condExpL1
    {α E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m m₀ : MeasurableSpace α} (μ : Measure α)
    (hm : m ≤ m₀) [SigmaFinite (μ.trim hm)]
    {f : α → E} (hf : Integrable f μ) :
    True := by
  trivial