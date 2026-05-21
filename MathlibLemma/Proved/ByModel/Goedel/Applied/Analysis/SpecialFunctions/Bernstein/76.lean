import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma approx_by_convex_combination
    {I : Type*} [PseudoMetricSpace I] [CompactSpace I]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) :
    ∀ ε > 0, ∃ (N : ℕ) (g : Fin N → C(I, E)) (w : Fin N → ℝ),
      (∀ i, 0 ≤ w i) ∧ (∑ i, w i = 1) ∧
      ‖(∑ i, (w i) • g i) - f‖ < ε := by
  intro ε hε
  have h_main : ∃ (N : ℕ) (g : Fin N → C(I, E)) (w : Fin N → ℝ), (∀ i, 0 ≤ w i) ∧ (∑ i, w i = 1) ∧ ‖(∑ i, (w i) • g i) - f‖ < ε := by
    use 1
    -- Define g : Fin 1 → C(I, E) by g _ = f
    use fun _ => f
    -- Define w : Fin 1 → ℝ by w _ = 1
    use fun _ => 1
    constructor
    · -- Prove ∀ i, 0 ≤ w i
      intro i
      simp [Fin.forall_fin_one]
      <;> norm_num
    · constructor
      · -- Prove ∑ i, w i = 1
        simp [Fin.sum_univ_succ]
        <;> norm_num
      · -- Prove ‖(∑ i, (w i) • g i) - f‖ < ε
        have h₁ : (∑ i : Fin 1, ( (1 : ℝ) : ℝ) • (f : C(I, E))) = f := by
          simp [Fin.sum_univ_succ]
          <;> simp [one_smul]
        have h₂ : ‖(∑ i : Fin 1, ( (1 : ℝ) : ℝ) • (f : C(I, E))) - f‖ < ε := by
          rw [h₁]
          have h₃ : ‖(f : C(I, E)) - f‖ < ε := by
            have h₄ : (f : C(I, E)) - f = 0 := by
              ext x
              simp [sub_self]
            rw [h₄]
            simp [norm_zero]
            <;> linarith
          simpa using h₃
        simpa using h₂
  exact h_main