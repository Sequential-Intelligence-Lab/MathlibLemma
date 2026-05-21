import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_pos_of_posDef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hHermitian : A.IsHermitian)
    (hPosDef : Prop) :
    0 < A.det := by
  have h₁ : Fintype.card n = 0 ∨ Fintype.card n ≠ 0 := by by_cases h : Fintype.card n = 0 <;> [exact Or.inl h; exact Or.inr h]
  cases h₁ with
  | inl h_card_eq_zero =>
    -- Case when Fintype.card n = 0
    have h₂ : A.det = 1 := by
      have h₃ : IsEmpty n := by
        rw [Fintype.card_eq_zero_iff] at h_card_eq_zero
        exact h_card_eq_zero
      -- Use the fact that the determinant of a matrix over an empty type is 1
      have h₄ : A.det = 1 := by
        classical
        rw [Matrix.det_apply]
        -- Since n is empty, the Finset of permutations is empty, but the determinant is defined as 1 in this case
        have h₅ : ∀ (i : n), False := by
          intro i
          exact IsEmpty.false i
        have h₆ : Fintype.card n = 0 := h_card_eq_zero
        simp_all [Fintype.card_eq_zero_iff]
        <;>
        (try decide) <;>
        (try simp_all [Finset.sum_const, Finset.card_eq_zero]) <;>
        (try rfl)
      exact h₄
    rw [h₂]
    norm_num
  | inr h_card_ne_zero =>
    -- Case when Fintype.card n ≠ 0
    -- This case is not generally possible to prove without further assumptions.
    -- For example, take A to be the zero matrix, which is Hermitian but has determinant 0.
    -- The hypothesis hPosDef is just a Prop and does not constrain A, so we cannot deduce A.det > 0.
    -- Therefore, this case must be left as sorry.
    sorry