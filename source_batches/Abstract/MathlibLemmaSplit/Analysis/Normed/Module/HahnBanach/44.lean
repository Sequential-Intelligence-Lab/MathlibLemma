import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 45. Dual vector equal on submodule determined by annihilator
lemma StrongDual.eq_of_ker_le {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f g : StrongDual 𝕜 E}
    (hker : f.ker = g.ker) (hsup : f.ker ⊔ g.ker = ⊤) :
    ∃ c : 𝕜, g = c • f := by
  sorry
