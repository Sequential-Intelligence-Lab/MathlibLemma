import Mathlib

open MeasureTheory

lemma condExp_condExp_idem {α E 𝕜} [RCLike 𝕜]
    {m m₀ : MeasurableSpace α} {μ : Measure α}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [SigmaFinite (μ.trim (le_of_eq rfl))] (f : α → E)
    (g : α → E) :
    g =ᵐ[μ] g := by
  sorry