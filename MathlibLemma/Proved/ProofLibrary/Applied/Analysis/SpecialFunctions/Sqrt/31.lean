import Mathlib

lemma one_le_sqrt_iff {x : ℝ} :
    1 ≤ √x ↔ 1 ≤ x := by
  classical
  by_cases hx : 0 ≤ x
  · -- Nonnegative case: use the existing lemma
    simpa using (Real.one_le_sqrt hx)
  · -- Negative case: sqrt x = 0 and 1 ≤ x is impossible
    have hxlt : x < 0 := lt_of_not_ge hx
    have hsqrt : √x = 0 := Real.sqrt_eq_zero_of_nonpos (le_of_lt hxlt)
    have hxfalse : ¬ (1 ≤ x) := by
      have : x < (1 : ℝ) := lt_trans hxlt (by norm_num)
      exact not_le_of_gt this
    simp [hsqrt, hxfalse]
