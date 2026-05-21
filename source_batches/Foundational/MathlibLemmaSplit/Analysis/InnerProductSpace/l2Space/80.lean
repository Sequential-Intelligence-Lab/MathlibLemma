import Mathlib

theorem lp.orthogonal_family_singleton
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (i : ι) :
    Orthogonal 𝕜 (fun x : G i => lp.single 2 i x) := by
  sorry
