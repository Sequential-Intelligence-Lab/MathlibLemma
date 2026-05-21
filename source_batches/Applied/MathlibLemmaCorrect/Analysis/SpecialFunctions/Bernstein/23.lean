import Mathlib

-- 24. Uniform convergence on a subinterval `[a,b] ⊆ [0,1]`
lemma bernsteinApproximation_uniform_subinterval
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) (a b : ℝ) (hab : 0 ≤ a) (hba : b ≤ 1) (h : a ≤ b) :
    Tendsto (fun n : ℕ => (fun x : {x // x ∈ Set.Icc a b} =>
        bernsteinApproximation n f ⟨x, by
          have hx : (x : ℝ) ∈ Set.Icc 0 1 := by
            exact ⟨le_trans hab x.property.1, le_trans x.property.2 hba⟩
          exact hx⟩))
      atTop
      (𝓝 (fun x => f ⟨x, by
        have hx : (x : ℝ) ∈ Set.Icc 0 1 := by
          exact ⟨le_trans hab x.property.1, le_trans x.property.2 hba⟩
        exact hx⟩)) := by
  sorry
