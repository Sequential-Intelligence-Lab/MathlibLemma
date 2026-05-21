import Mathlib

lemma LinearMap.trace_comp_eq_zero_of_image_le_ker
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M) (h : LinearMap.range f ≤ LinearMap.ker g)
    [Module.Free R M] [Module.Finite R M] :
    LinearMap.trace R M (g ∘ₗ f) = 0 := by
  -- First show that the composition g ∘ₗ f is the zero map
  have hcomp : g ∘ₗ f = 0 := by
    ext x
    -- f x is in the range of f, so by h it's in the kernel of g
    -- hence g (f x) = 0
    simpa [LinearMap.comp_apply, LinearMap.mem_ker] using h ⟨x, rfl⟩
  -- Then use linearity of the trace: trace of the zero map is zero
  simpa [hcomp] using (LinearMap.trace R M).map_zero
