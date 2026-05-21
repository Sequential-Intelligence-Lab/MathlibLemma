import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_mul_scalarMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (r : R) :
    ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
  have h_main : ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
    calc
      ((r • (1 : Matrix n n R))).trace = ∑ i : n, (r • (1 : Matrix n n R)) i i := by
        simp [Matrix.trace]
      _ = ∑ i : n, (r * (1 : Matrix n n R) i i) := by
        simp [Matrix.smul_apply]
      _ = ∑ i : n, r := by
        apply Finset.sum_congr rfl
        intro i _
        have h₁ : (1 : Matrix n n R) i i = 1 := by
          simp [Matrix.one_apply, if_pos]
          <;>
          simp_all [eq_self_iff_true, and_true]
        rw [h₁]
        <;>
        simp [mul_one]
      _ = (Fintype.card n : R) * r := by
        simp [Finset.sum_const, nsmul_eq_mul, mul_comm]
        <;>
        ring_nf
        <;>
        simp_all [Fintype.card_fin]
        <;>
        norm_cast
        <;>
        simp_all [mul_comm]
  exact h_main