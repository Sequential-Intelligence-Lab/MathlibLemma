import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 5. Real/complex extension uniqueness when agreeing on a dense set
lemma StrongDual.ext_of_dense {𝕜 E : Type*} [IsROrC 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] {s : Set E} (hs : Dense s)
    {f g : StrongDual 𝕜 E} (h : ∀ x ∈ s, f x = g x) :
    f = g := by
  sorry
