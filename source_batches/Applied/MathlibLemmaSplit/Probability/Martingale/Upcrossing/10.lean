import Mathlib

lemma hittingBtwn_comp_time_increasing
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ}
    {φ : ι → ι} (hφ : StrictMono φ) (s : Set ℝ) (c N : ι) :
    hittingBtwn (fun i ω => f (φ i) ω) s c N =
    φ⁻¹' (hittingBtwn f s (φ c) (φ N)) := by
  sorry
