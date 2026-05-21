import Mathlib

/-- A function of two variables which is Lipschitz in each variable separately with constants
`K₁` and `K₂` is jointly Lipschitz with constant `K₁ + K₂`. -/
lemma LipschitzWith_sum_of_LipschitzIn_each
    {X Y Z : Type*} [MetricSpace X] [MetricSpace Y] [MetricSpace Z]
    {f : X → Y → Z} {K₁ K₂ : ℝ}
    (h1 : ∀ y, LipschitzWith K₁ (fun x => f x y))
    (h2 : ∀ x, LipschitzWith K₂ (fun y => f x y)) :
    LipschitzWith (K₁ + K₂) (fun p : X × Y => f p.1 p.2) := by
  sorry
