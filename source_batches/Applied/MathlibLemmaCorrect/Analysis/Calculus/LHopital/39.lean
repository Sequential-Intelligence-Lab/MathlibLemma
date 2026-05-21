import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma HasDerivAt.inv_fun_lhopital
    {f g : ℝ → ℝ} {a : ℝ}
    (hf : StrictMono f)
    (hdf : DifferentiableAt ℝ f a)
    (hg : DifferentiableAt ℝ g (f a))
    (h0 : deriv f a ≠ 0) :
    Tendsto (fun x => (g x - g (f a)) / (x - f a)) (𝓝[≠] (f a)) (𝓝 (deriv (g ∘ f) a / deriv f a)) := by
  sorry

/-
  Some auxiliary topology / filter lemmas that might be missing.
-/
