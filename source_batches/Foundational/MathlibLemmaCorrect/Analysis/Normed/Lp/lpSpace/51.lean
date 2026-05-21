import Mathlib

lemma lp.tendsto_coordinatewise_of_tendsto
    {α ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {l : Filter α} {F : α → lp E p} {f : lp E p}
    (h : Tendsto F l (𝓝 f)) (i : ι) :
    Tendsto (fun a => F a i) l (𝓝 (f i)) := by
  sorry
