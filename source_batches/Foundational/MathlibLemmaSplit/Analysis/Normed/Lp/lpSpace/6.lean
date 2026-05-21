import Mathlib

lemma Memℓp_smul_iff {α : Type*} {E : α → Type*} {𝕜 : Type*}
    [NormedRing 𝕜] [∀ i, NormedAddCommGroup (E i)] [∀ i, Module 𝕜 (E i)]
    [∀ i, IsBoundedSMul 𝕜 (E i)]
    {p : ℝ≥0∞} (c : 𝕜) {f : ∀ i, E i} :
    Memℓp (c • f) p ↔ Memℓp f p := by
  sorry
