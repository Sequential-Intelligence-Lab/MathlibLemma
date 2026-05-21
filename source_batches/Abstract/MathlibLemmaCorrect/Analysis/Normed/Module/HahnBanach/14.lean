import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 15. StrongDual is reflexive in finite-dim case
lemma StrongDual.reflexive_of_finiteDimensional {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [FiniteDimensional 𝕜 E] :
    Isometry
      (fun x : E => fun (f : StrongDual 𝕜 E) => f x) := by
  sorry
