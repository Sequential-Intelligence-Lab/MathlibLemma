import Mathlib

lemma Real.rpow_natCast_strictMono_of_gt_one {x : ℝ} (hx : 1 < x) :
    StrictMono fun n : ℕ => x ^ (n : ℝ) := by
  intro m n h_lt
  apply Real.rpow_lt_rpow_of_exponent_lt hx
  exact_mod_cast h_lt
