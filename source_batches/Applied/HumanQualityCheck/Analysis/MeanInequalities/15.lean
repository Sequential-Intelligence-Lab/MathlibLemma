import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.young_inequality_strict
    {a b p q : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hpq : p.HolderConjugate q) (hne : a ^ p ≠ b ^ q) :
    a * b < a ^ p / p + b ^ q / q := by
  have hp_pos : 0 < 1 / p := HolderTriple.one_div_pos hpq
  have hq_pos : 0 < 1 / q := HolderTriple.one_div_pos hpq.symm
  have h_sum : 1 / p + 1 / q = 1 := by rw [hpq.one_div_add_one_div, one_div_one]

  let x := p * Real.log a
  let y := q * Real.log b

  have h_diff : x ≠ y := by
    contrapose! hne
    dsimp only [x, y] at hne
    rw [Real.rpow_def_of_pos ha, Real.rpow_def_of_pos hb]
    rw [mul_comm _ p, mul_comm _ q]
    rw [hne]
  have ineq := strictConvexOn_exp.2
    (Set.mem_univ x) (Set.mem_univ y) h_diff hp_pos hq_pos h_sum

  simp only [smul_eq_mul] at ineq
  rw [show 1 / p * x + 1 / q * y = Real.log (a * b) by
    dsimp only [x, y]
    field_simp [hpq, hpq.symm]
    rw [Real.log_mul ha.ne' hb.ne']
    ring_nf
    field_simp [hpq.ne_zero, hpq.symm.ne_zero]
    ] at ineq
  rw [Real.exp_log (mul_pos ha hb)] at ineq
  dsimp only [x, y] at ineq
  rw [mul_comm p (Real.log a), mul_comm q (Real.log b)] at ineq
  rw [← Real.rpow_def_of_pos ha, ← Real.rpow_def_of_pos hb] at ineq
  rw [div_eq_inv_mul, div_eq_inv_mul]
  rw [div_eq_inv_mul, div_eq_inv_mul] at ineq
  ring_nf at ineq
  exact ineq
