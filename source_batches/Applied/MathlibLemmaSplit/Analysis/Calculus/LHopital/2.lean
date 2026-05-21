import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.lhopital_zero_right_on_Ioo_of_tendsto_mul
    {a b : ℝ} {f g h f' g' : ℝ → ℝ} {l : Filter ℝ}
    (hab : a < b)
    (hf : ∀ x ∈ Ioo a b, HasDerivAt f (f' x) x)
    (hg : ∀ x ∈ Ioo a b, HasDerivAt g (g' x) x)
    (hgz : ∀ x ∈ Ioo a b, g x ≠ 0)
    (hg' : ∀ x ∈ Ioo a b, g' x ≠ 0)
    (hfa : Tendsto f (𝓝[>] a) (𝓝 0))
    (hga : Tendsto g (𝓝[>] a) (𝓝 0))
    (htend : Tendsto (fun x => h x * f' x / g' x) (𝓝[>] a) l) :
    Tendsto (fun x => h x * f x / g x) (𝓝[>] a) l := by
  sorry
