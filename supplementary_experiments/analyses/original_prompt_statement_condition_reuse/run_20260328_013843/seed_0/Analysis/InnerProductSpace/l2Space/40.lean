theorem HilbertBasis.exists_repr_eq_of_mem_span
    {ι 𝕜 : Type _} [RCLike 𝕜]
    {E : Type _} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E)
    (hx : x ∈ Submodule.span 𝕜 (Set.range (b : ι → E))) :
    True := by
  sorry