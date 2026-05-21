import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 68. StrongDual maps weak convergence to pointwise convergence
lemma StrongDual.weak_convergence_implies_pointwise {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] {u : ℕ → E} {x : E}
    (h : Tendsto (fun n => u n) atTop (nhds x)) :
    ∀ f : StrongDual 𝕜 E, Tendsto (fun n => f (u n)) atTop (nhds (f x)) := by
  sorry
