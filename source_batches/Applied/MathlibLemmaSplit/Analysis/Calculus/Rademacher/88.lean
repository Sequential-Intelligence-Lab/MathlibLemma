import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 89. Lipschitz regularity of distance between two Lipschitz maps
lemma lipschitzWith_dist_of_Lipschitz
    {E F : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C₁ C₂ : ℝ≥0} {f g : E → F}
    (hf : LipschitzWith C₁ f) (hg : LipschitzWith C₂ g) :
    LipschitzWith (C₁ + C₂) (fun x => dist (f x) (g x)) := by
  sorry
