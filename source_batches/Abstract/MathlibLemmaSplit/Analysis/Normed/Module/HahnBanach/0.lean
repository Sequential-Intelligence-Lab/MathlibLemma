import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 1. Uniqueness of norm-preserving extension under density
lemma StrongDual.ext_of_isClosed_le {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] {p : Submodule 𝕜 E} (hp : p.IsClosed)
    {f g : StrongDual 𝕜 E} (hfg : ‖f‖ = ‖g‖)
    (hres : ∀ x : p, f x = g x) :
    f = g := by
  sorry
