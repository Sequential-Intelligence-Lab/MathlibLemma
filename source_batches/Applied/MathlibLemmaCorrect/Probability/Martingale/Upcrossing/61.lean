import Mathlib

lemma upcrossings_comp_mul_pos
    {Ω} {a b c : ℝ} (hc : 0 < c) {f : ℕ → Ω → ℝ} :
    upcrossings (c*a) (c*b) (fun n ω => c * f n ω) =
      upcrossings a b f := by
  sorry
