import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_ite_support
    [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α] [DecidableEq α]
    (v w : m → α) :
    (Finset.univ.sum fun i : m => v i * w i) =
      (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)).sum
        (fun i => v i * w i) := by
  have h_main : (Finset.univ.sum fun i : m => v i * w i) = (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)).sum (fun i => v i * w i) + (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))).sum (fun i => v i * w i) := by
    have h₁ : (Finset.univ.sum fun i : m => v i * w i) = (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)).sum (fun i => v i * w i) + (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))).sum (fun i => v i * w i) := by
      have h₂ : (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)) ∪ (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))) = Finset.univ := by
        apply Finset.ext
        intro i
        simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
        by_cases h : v i ≠ 0 ∧ w i ≠ 0
        · simp_all
        · simp_all
      have h₃ : Disjoint (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)) (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))) := by
        apply Finset.disjoint_left.mpr
        intro i hi₁ hi₂
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi₁ hi₂
        tauto
      calc
        (Finset.univ.sum fun i : m => v i * w i) = (Finset.univ.sum fun i : m => v i * w i) := rfl
        _ = ((Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)) ∪ (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0)))).sum (fun i => v i * w i) := by rw [h₂]
        _ = (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)).sum (fun i => v i * w i) + (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))).sum (fun i => v i * w i) := by
          rw [Finset.sum_union h₃]
    exact h₁
  
  have h_complement_zero : (Finset.univ.filter (fun i : m => ¬(v i ≠ 0 ∧ w i ≠ 0))).sum (fun i => v i * w i) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    have h₁ : ¬(v i ≠ 0 ∧ w i ≠ 0) := by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
      exact hi
    have h₂ : v i = 0 ∨ w i = 0 := by
      by_cases h : v i = 0
      · exact Or.inl h
      · have h₃ : ¬(v i ≠ 0 ∧ w i ≠ 0) := h₁
        have h₄ : v i ≠ 0 := h
        have h₅ : ¬(w i ≠ 0) := by
          intro h₅
          apply h₃
          exact ⟨h₄, h₅⟩
        have h₆ : w i = 0 := by
          by_contra h₆
          have h₇ : w i ≠ 0 := h₆
          exact h₅ h₇
        exact Or.inr h₆
    cases h₂ with
    | inl h₂ =>
      have h₃ : v i * w i = 0 := by
        rw [h₂]
        simp [mul_zero]
      exact h₃
    | inr h₂ =>
      have h₃ : v i * w i = 0 := by
        rw [h₂]
        simp [zero_mul]
      exact h₃
  
  have h_final : (Finset.univ.sum fun i : m => v i * w i) = (Finset.univ.filter (fun i : m => v i ≠ 0 ∧ w i ≠ 0)).sum (fun i => v i * w i) := by
    rw [h_main]
    rw [h_complement_zero]
    <;> simp [add_zero]
  
  exact h_final
