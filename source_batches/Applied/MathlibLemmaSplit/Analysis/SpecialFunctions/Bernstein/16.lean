import Mathlib

-- 17. Equicontinuity of a family dominated by a single continuous function and a Lipschitz kernel
lemma equicontinuous_of_dominated
    {X E : Type*} [TopologicalSpace X] [CompactSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (F : ℕ → C(X, E))
    (k : X → ℝ) (hk : Continuous k) (hk0 : ∀ x, 0 ≤ k x)
    (hbound : ∀ n x, ‖F n x‖ ≤ k x) :
    Equicontinuous (fun n => (F n : X → E)) := by
  sorry
