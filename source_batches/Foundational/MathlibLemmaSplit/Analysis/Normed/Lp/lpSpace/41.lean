import Mathlib

lemma lp.norm_const_smul_eq {α : Type*} {E : α → Type*} {𝕜 : Type*}
    [NormedDivisionRing 𝕜] [∀ i, NormedAddCommGroup (E i)]
    [∀ i, Module 𝕜 (E i)] [∀ i, IsBoundedSMul 𝕜 (E i)]
    {p : ℝ≥0∞} (hp : p ≠ 0) (c : 𝕜) (f : lp E p) :
    ‖c • f‖ = ‖c‖ * ‖f‖ := by
  sorry
