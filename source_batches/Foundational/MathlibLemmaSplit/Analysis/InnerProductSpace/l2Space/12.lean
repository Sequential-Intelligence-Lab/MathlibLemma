import Mathlib

theorem lp.inner_induction_on_support {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [DecidableEq ι]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (p : lp G 2 → Prop)
    (h0 : p 0)
    (hs : ∀ i x f, i ∉ Function.support f → p f → p (lp.single 2 i x + f))
    (f : lp G 2) :
    p f := by
  sorry
